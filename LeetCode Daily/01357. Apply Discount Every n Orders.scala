class Cashier(_n: Int, _discount: Int, _products: Array[Int], _prices: Array[Int]) {
  private val prices = _products.zip(_prices).toMap
  private var customers = 0

  def getBill(product: Array[Int], amount: Array[Int]): Double = {
    customers += 1
    val subtotal = product.indices.iterator.map { i =>
      prices(product(i)).toDouble * amount(i)
    }.sum
    if (customers % _n == 0) subtotal * (100 - _discount) / 100.0
    else subtotal
  }
}
