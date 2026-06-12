class PaymentResult {
  const PaymentResult({
    required this.isSuccess,
    required this.reference,
    required this.message,
  });

  final bool isSuccess;
  final String reference;
  final String message;
}

class PaymentService {
  const PaymentService();

  Future<PaymentResult> payWithBankili({
    required String phoneNumber,
    required int amount,
  }) async {
    await Future<void>.delayed(const Duration(milliseconds: 600));

    final cleanPhone = phoneNumber.replaceAll(' ', '');
    if (cleanPhone.length < 6) {
      return const PaymentResult(
        isSuccess: false,
        reference: '',
        message: 'Numero Bankili invalide.',
      );
    }

    return PaymentResult(
      isSuccess: true,
      reference: 'BNK-${DateTime.now().millisecondsSinceEpoch}',
      message: 'Paiement Bankili valide.',
    );
  }
}
