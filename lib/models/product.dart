class ProductModel {
  final String id;
  final String namaProduk;
  final double harga;
  final String categoryId;
  final String deskripsiSingkat;
  final String deskripsiPanjang;
  final String beratBersih; // e.g. "200 gr"
  final String packaging; // e.g. "Jar / Box"
  final String tanggalKadaluarsa; // e.g. "14 hari"
  final String image; // for placeholder, keep as asset path or empty

  ProductModel({
    required this.id,
    required this.namaProduk,
    required this.harga,
    required this.categoryId,
    required this.deskripsiSingkat,
    required this.deskripsiPanjang,
    required this.beratBersih,
    required this.packaging,
    required this.tanggalKadaluarsa,
    this.image = '',
  });
}
