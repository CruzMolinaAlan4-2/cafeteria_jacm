class SitiosInteresResponse {
    bool? success;
    int? code;
    List<SitioInteres>? data;
    String? message;

    SitiosInteresResponse({
        this.success,
        this.code,
        this.data,
        this.message,
    });

    factory SitiosInteresResponse.fromJson(Map<String, dynamic> json) => SitiosInteresResponse(
        success: json["success"],
        code: json["code"],
        data: json["data"] == null ? [] : List<SitioInteres>.from(json["data"]!.map((x) => SitioInteres.fromJson(x))),
        message: json["message"],
    );

    Map<String, dynamic> toJson() => {
        "success": success,
        "code": code,
        "data": data == null ? [] : List<dynamic>.from(data!.map((x) => x.toJson())),
        "message": message,
    };
}

class SitioInteres {
    int? id;
    String? nombreSitio;
    String? imgSitio;
    int? destinoId;

    SitioInteres({
        this.id,
        this.nombreSitio,
        this.imgSitio,
        this.destinoId,
    });

    factory SitioInteres.fromJson(Map<String, dynamic> json) => SitioInteres(
        id: json["id"],
        nombreSitio: json["nombre_sitio"],
        imgSitio: json["img_sitio"],
        destinoId: json["destino_id"],
    );

    Map<String, dynamic> toJson() => {
        "id": id,
        "nombre_sitio": nombreSitio,
        "img_sitio": imgSitio,
        "destino_id": destinoId,
    };
}
