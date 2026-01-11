import 'dart:async';

import 'package:path/path.dart';

import 'package:sqflite/sqflite.dart';

class DatabaseHelper {
  static final DatabaseHelper instance = DatabaseHelper._internal();

  static Database? _database;

  DatabaseHelper._internal();

  static const String _databaseName = 'smart_spending.db';
  static const int _databaseVersion = 4;

  // =========================
  // PUBLIC DB ACCESS
  // =========================
  Future<Database> get database async {
    if (_database != null) return _database!;
    _database = await _initDatabase();
    return _database!;
  }

  // =========================
  // INIT DATABASE
  // =========================
  Future<Database> _initDatabase() async {
    final dbPath = await getDatabasesPath();
    final path = join(dbPath, _databaseName);

    return await openDatabase(
      path,
      version: _databaseVersion,
      onCreate: _onCreate,
      onUpgrade: _onUpgrade,
    );
  }

  // =========================
  // CREATE TABLES
  // =========================
  Future<void> _onCreate(Database db, int version) async {
    await db.execute('''
      CREATE TABLE budgets (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        month INTEGER NOT NULL,
        year INTEGER NOT NULL,
        amount REAL NOT NULL CHECK(amount > 0),
        created_at TEXT NOT NULL,
        updated_at TEXT NOT NULL,
        UNIQUE(month, year)
      );
    ''');

    await db.execute('''
      CREATE TABLE expenses (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        amount REAL NOT NULL CHECK(amount > 0),
        description TEXT NOT NULL,
        type TEXT NOT NULL,
        date TEXT NOT NULL,
        created_at TEXT NOT NULL
      );
    ''');

    await db.execute('''
      CREATE TABLE product_prices (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_name TEXT NOT NULL,
        price REAL NOT NULL CHECK(price > 0),
        supermarket TEXT NOT NULL,
        location TEXT NOT NULL,
        date TEXT NOT NULL,
        created_at TEXT NOT NULL,
        synced INTEGER NOT NULL DEFAULT 0,
        server_id TEXT
      );
    ''');

    // Índices críticos para performance
    await db.execute(
      'CREATE INDEX idx_expenses_date ON expenses(date);',
    );
    await db.execute(
      'CREATE INDEX idx_product_prices_name ON product_prices(product_name);',
    );
    await db.execute(
      'CREATE INDEX idx_product_prices_price ON product_prices(price);',
    );

    // Tabla para productos observados (para notificaciones)
    await db.execute('''
      CREATE TABLE observed_products (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        product_name TEXT NOT NULL,
        zone TEXT NOT NULL,
        created_at TEXT NOT NULL,
        UNIQUE(product_name, zone)
      );
    ''');

    await db.execute(
      'CREATE INDEX idx_observed_products_name ON observed_products(product_name);',
    );

    // Tabla para historial de ahorros mensuales
    await db.execute('''
      CREATE TABLE monthly_savings (
        id INTEGER PRIMARY KEY AUTOINCREMENT,
        year_month TEXT NOT NULL,
        amount REAL NOT NULL,
        created_at TEXT NOT NULL,
        UNIQUE(year_month)
      );
    ''');

    await db.execute(
      'CREATE INDEX idx_monthly_savings_year_month ON monthly_savings(year_month);',
    );
  }

  // =========================
  // MIGRATIONS
  // =========================
  Future<void> _onUpgrade(
      Database db, int oldVersion, int newVersion) async {
    if (oldVersion < 2) {
      await db.execute(
          'ALTER TABLE product_prices ADD COLUMN synced INTEGER NOT NULL DEFAULT 0;');
      await db.execute(
          'ALTER TABLE product_prices ADD COLUMN server_id TEXT;');
      await db.execute(
          'CREATE INDEX IF NOT EXISTS idx_product_prices_synced ON product_prices(synced);');
    }
    if (oldVersion < 3) {
      // Tabla para productos observados (para notificaciones)
      await db.execute('''
        CREATE TABLE observed_products (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          product_name TEXT NOT NULL,
          zone TEXT NOT NULL,
          created_at TEXT NOT NULL,
          UNIQUE(product_name, zone)
        );
      ''');
      await db.execute(
        'CREATE INDEX IF NOT EXISTS idx_observed_products_name ON observed_products(product_name);',
      );
    }
    if (oldVersion < 4) {
      // Tabla para historial de ahorros mensuales
      await db.execute('''
        CREATE TABLE monthly_savings (
          id INTEGER PRIMARY KEY AUTOINCREMENT,
          year_month TEXT NOT NULL,
          amount REAL NOT NULL,
          created_at TEXT NOT NULL,
          UNIQUE(year_month)
        );
      ''');
      await db.execute(
        'CREATE INDEX IF NOT EXISTS idx_monthly_savings_year_month ON monthly_savings(year_month);',
      );
    }
  }

  // =========================
  // UTILITIES
  // =========================
  Future<void> close() async {
    final db = await database;
    await db.close();
  }
}

