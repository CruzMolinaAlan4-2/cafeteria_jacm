class DestinosResponse {
    bool? success;
    int? code;
    List<Destino>? data;
    String? message;

    DestinosResponse({
        this.success,
        this.code,
        this.data,
        this.message,
    });

    factory DestinosResponse.fromJson(Map<String, dynamic> json) => DestinosResponse(
        success: json["success"],
        code: json["code"],
        data: json["data"] == null ? [] : List<Destino>.from(json["data"]!.map((x) => Destino.fromJson(x))),
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "code": code,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "message": message,
    };
}

class Destino {
    int? id;
    String? nombreDestino;
    String? fotoPortada;
    String? descripcion;

    Destino({
        this.id,
        this.nombreDestino,
        this.fotoPortada,
        this.descripcion,
    });

    factory Destino.fromJson(Map<String, dynamic> json) => Destino(
        id: json["id"],
        nombreDestino: json["nombre_destino"],
        fotoPortada: json["foto_portada"],
        descripcion: json["descripcion"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nombre_destino": nombreDestino,
        "foto_portada": fotoPortada,
        "descripcion": descripcion,
    };
}

