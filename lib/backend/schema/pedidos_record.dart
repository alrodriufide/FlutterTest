import 'dart:async';

import 'package:collection/collection.dart';

import '/backend/schema/util/firestore_util.dart';

import 'index.dart';
import '/flutter_flow/flutter_flow_util.dart';

class PedidosRecord extends FirestoreRecord {
  PedidosRecord._(
    DocumentReference reference,
    Map<String, dynamic> data,
  ) : super(reference, data) {
    _initializeFields();
  }

  // "numero_pedido" field.
  int? _numeroPedido;
  int get numeroPedido => _numeroPedido ?? 0;
  bool hasNumeroPedido() => _numeroPedido != null;

  // "fecha_pedido" field.
  DateTime? _fechaPedido;
  DateTime? get fechaPedido => _fechaPedido;
  bool hasFechaPedido() => _fechaPedido != null;

  // "monto_total" field.
  double? _montoTotal;
  double get montoTotal => _montoTotal ?? 0.0;
  bool hasMontoTotal() => _montoTotal != null;

  // "estado" field.
  String? _estado;
  String get estado => _estado ?? '';
  bool hasEstado() => _estado != null;

  // "usuario_ref" field.
  DocumentReference? _usuarioRef;
  DocumentReference? get usuarioRef => _usuarioRef;
  bool hasUsuarioRef() => _usuarioRef != null;

  void _initializeFields() {
    _numeroPedido = castToType<int>(snapshotData['numero_pedido']);
    _fechaPedido = snapshotData['fecha_pedido'] as DateTime?;
    _montoTotal = castToType<double>(snapshotData['monto_total']);
    _estado = snapshotData['estado'] as String?;
    _usuarioRef = snapshotData['usuario_ref'] as DocumentReference?;
  }

  static CollectionReference get collection =>
      FirebaseFirestore.instance.collection('pedidos');

  static Stream<PedidosRecord> getDocument(DocumentReference ref) =>
      ref.snapshots().map((s) => PedidosRecord.fromSnapshot(s));

  static Future<PedidosRecord> getDocumentOnce(DocumentReference ref) =>
      ref.get().then((s) => PedidosRecord.fromSnapshot(s));

  static PedidosRecord fromSnapshot(DocumentSnapshot snapshot) =>
      PedidosRecord._(
        snapshot.reference,
        mapFromFirestore(snapshot.data() as Map<String, dynamic>),
      );

  static PedidosRecord getDocumentFromData(
    Map<String, dynamic> data,
    DocumentReference reference,
  ) =>
      PedidosRecord._(reference, mapFromFirestore(data));

  @override
  String toString() =>
      'PedidosRecord(reference: ${reference.path}, data: $snapshotData)';

  @override
  int get hashCode => reference.path.hashCode;

  @override
  bool operator ==(other) =>
      other is PedidosRecord &&
      reference.path.hashCode == other.reference.path.hashCode;
}

Map<String, dynamic> createPedidosRecordData({
  int? numeroPedido,
  DateTime? fechaPedido,
  double? montoTotal,
  String? estado,
  DocumentReference? usuarioRef,
}) {
  final firestoreData = mapToFirestore(
    <String, dynamic>{
      'numero_pedido': numeroPedido,
      'fecha_pedido': fechaPedido,
      'monto_total': montoTotal,
      'estado': estado,
      'usuario_ref': usuarioRef,
    }.withoutNulls,
  );

  return firestoreData;
}

class PedidosRecordDocumentEquality implements Equality<PedidosRecord> {
  const PedidosRecordDocumentEquality();

  @override
  bool equals(PedidosRecord? e1, PedidosRecord? e2) {
    return e1?.numeroPedido == e2?.numeroPedido &&
        e1?.fechaPedido == e2?.fechaPedido &&
        e1?.montoTotal == e2?.montoTotal &&
        e1?.estado == e2?.estado &&
        e1?.usuarioRef == e2?.usuarioRef;
  }

  @override
  int hash(PedidosRecord? e) => const ListEquality().hash([
        e?.numeroPedido,
        e?.fechaPedido,
        e?.montoTotal,
        e?.estado,
        e?.usuarioRef
      ]);

  @override
  bool isValidKey(Object? o) => o is PedidosRecord;
}
