import Foundation

class RunStorage {

    private let dataDirectory: URL
    private let fileDirectory: URL

    init() {
        self.dataDirectory = URL(fileURLWithPath: "Data", isDirectory: true) // Crée une propriété URL vers le dossier 
        self.fileDirectory = URL(fileURLWithPath: "Data/runs.json")          // Crée une propriété URL vers le fichier contenant les données des activités

        do {
            try FileManager.default.createDirectory(
                at: dataDirectory,
                withIntermediateDirectories: true
            )
        } catch {
            print("Failed to create data directory: \(error)")
        }
    }

    func save(runs: [Run]) throws {     // écrit les runs au fichier
        let encoder = JSONEncoder()
        encoder.outputFormatting = [.prettyPrinted, .sortedKeys]    // organisation
        encoder.dateEncodingStrategy = .iso8601         // valeurs "Date" -> string normal

        let data = try encoder.encode(runs)
        try data.write(to: fileDirectory)
    }

    func load() throws -> [Run] {   // récupère les données du JSON
        guard FileManager.default.fileExists(atPath: fileDirectory.path) else {
            return []
        }
        let data = try Data(contentsOf: fileDirectory)
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601

        return try decoder.decode([Run].self, from: data)
    }

    // func save(runs: [Run]) throws {
    //     let fileManager = FileManager.default

    //     try fileManager.createDirectory(
    //         at: fileURL.deletingLastPathComponent(),
    //         withIntermediateDirectories: true
    //     )

    //     let encoder = JSONEncoder()
    //     encoder.dateEncodingStrategy = .iso8601
    //     encoder.outputFormatting = [.prettyPrinted, .sortedKeys]

    //     let data = try encoder.encode(runs)

    //     try data.write(to: fileURL, options: .atomic)
    // }

    // func load() throws -> [Run] {
    //     guard FileManager.default.fileExists(atPath: fileURL.path) else {
    //         return []
    //     }

    //     let data = try Data(contentsOf: fileURL)

    //     let decoder = JSONDecoder()
    //     decoder.dateDecodingStrategy = .iso8601

    //     return try decoder.decode([Run].self, from: data)
    // }
}