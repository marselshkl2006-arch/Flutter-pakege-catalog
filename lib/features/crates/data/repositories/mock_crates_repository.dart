import '../../domain/models/crate.dart';
import '../../domain/repositories/crates_repository.dart';

class MockCratesRepository implements CratesRepository {
  static final _realCrates = [
    Crate(id: 'serde', version: '1.0.200', description: 'A generic serialization/deserialization framework', downloads: 800000000),
    Crate(id: 'tokio', version: '1.38.0', description: 'An event-driven, non-blocking I/O platform', downloads: 500000000),
    Crate(id: 'rand', version: '0.8.5', description: 'Random number generators and other randomness functionality', downloads: 600000000),
    Crate(id: 'reqwest', version: '0.12.0', description: 'higher level HTTP client library', downloads: 280000000),
    Crate(id: 'clap', version: '4.5.0', description: 'A simple to use, efficient, and full-featured Command Line Argument Parser', downloads: 450000000),
    Crate(id: 'anyhow', version: '1.0.86', description: 'Flexible concrete Error type built on std::error::Error', downloads: 480000000),
    Crate(id: 'thiserror', version: '1.0.63', description: 'derive(Error) for custom error types', downloads: 560000000),
    Crate(id: 'rayon', version: '1.10.0', description: 'Simple work-stealing parallelism for Rust', downloads: 330000000),
    Crate(id: 'serde_json', version: '1.0.117', description: 'A JSON serialization file format', downloads: 620000000),
    Crate(id: 'hyper', version: '1.4.0', description: 'A protective and efficient HTTP library for all', downloads: 400000000),
    Crate(id: 'axum', version: '0.7.5', description: 'Web framework that focuses on ergonomics and modularity', downloads: 130000000),
    Crate(id: 'tracing', version: '0.1.40', description: 'Application-level tracing for Rust', downloads: 360000000),
    Crate(id: 'log', version: '0.4.22', description: 'A lightweight logging facade for Rust', downloads: 700000000),
    Crate(id: 'regex', version: '1.10.5', description: 'An implementation of regular expressions for Rust', downloads: 650000000),
    Crate(id: 'chrono', version: '0.4.38', description: 'Date and time library for Rust', downloads: 380000000),
    Crate(id: 'uuid', version: '1.9.1', description: 'A library to generate and parse UUIDs', downloads: 340000000),
    Crate(id: 'url', version: '2.5.0', description: 'URL library for Rust, based on the WHATWG URL Standard', downloads: 420000000),
    Crate(id: 'base64', version: '0.22.1', description: 'encodes and decodes base64 as bytes or utf8', downloads: 500000000),
    Crate(id: 'futures', version: '0.3.30', description: 'An implementation of futures and streams', downloads: 460000000),
    Crate(id: 'once_cell', version: '1.19.0', description: 'Single assignment cells and lazy values', downloads: 640000000),
    Crate(id: 'parking_lot', version: '0.12.3', description: 'More compact and efficient implementations of the standard synchronization primitives', downloads: 410000000),
    Crate(id: 'itertools', version: '0.13.0', description: 'Extra iterator adaptors, iterator methods, free functions, and macros', downloads: 430000000),
    Crate(id: 'syn', version: '2.0.70', description: 'Parser for Rust source code', downloads: 900000000),
    Crate(id: 'quote', version: '1.0.36', description: 'Quasi-quoting macro quote!(...)', downloads: 800000000),
    Crate(id: 'bytes', version: '1.6.0', description: 'Types and traits for working with bytes', downloads: 580000000),
  ];

  @override
  Future<(List<Crate>, bool)> getCrates({String query = '', int page = 1}) async {
    await Future.delayed(const Duration(milliseconds: 500));
    if (query.isNotEmpty) {
      final filtered = _realCrates.where((c) => c.id.contains(query.toLowerCase())).toList();
      return (filtered, false);
    }
    return (_realCrates, false);
  }

  @override
  Future<Crate> getCrateById(String id) async {
    await Future.delayed(const Duration(milliseconds: 300));
    return _realCrates.firstWhere((c) => c.id == id, orElse: () => throw Exception('Not found'));
  }
}
