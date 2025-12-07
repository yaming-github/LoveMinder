//
//  BreakStore.swift
//  LoveMinder
//
//  Created by Yaming Zhang on 12/6/25.
//

import Foundation
import Combine

final class BreakStore: ObservableObject {
    @Published private(set) var records: [BreakRecord] = []
    
    private let filename = "break_records.json"
    private var cancellables = Set<AnyCancellable>()
    
    init() {
        load()

        $records
            .sink { [weak self] _ in self?.save() }
            .store(in: &cancellables)
    }
    
    private func fileURL() -> URL {
        FileManager.default
            .urls(for: .documentDirectory, in: .userDomainMask)[0]
            .appendingPathComponent(filename)
    }
    
    private func load() {
        let url = fileURL()
        guard let data = try? Data(contentsOf: url),
              let decoded = try? JSONDecoder().decode([BreakRecord].self, from: data)
        else { return }
        
        self.records = decoded.sorted { $0.start > $1.start }
    }
    
    private func save() {
        let url = fileURL()
        guard let data = try? JSONEncoder().encode(records) else { return }
        try? data.write(to: url)
    }
    
    func add(_ record: BreakRecord) {
        records.insert(record, at: 0)
    }
    
    func delete(_ record: BreakRecord) {
        records.removeAll { $0.id == record.id }
    }
}

extension BreakStore {
    static let preview = BreakStore()
}
