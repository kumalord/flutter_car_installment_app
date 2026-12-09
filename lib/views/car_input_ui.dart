// ignore_for_file: deprecated_member_use

import 'package:flutter/material.dart';

class CarInputUi extends StatefulWidget {
  const CarInputUi({super.key});

  @override
  State<CarInputUi> createState() => _CarInputUiState();
}

class _CarInputUiState extends State<CarInputUi> {
  final TextEditingController _carPriceCtrl = TextEditingController();
  final TextEditingController _downPercentCtrl = TextEditingController();
  final TextEditingController _interestCtrl = TextEditingController();

  final List<int> _monthOptions = [24, 36, 48, 60, 72, 84];
  int _selectedMonths = 24;

  double? _monthlyInstallment;

  void _showWarningSnackBar(String message) {
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        backgroundColor: const Color(0xFFF44336),
        behavior: SnackBarBehavior.fixed,
        content: Text(
          message,
          style: const TextStyle(color: Colors.white, fontSize: 15),
        ),
      ),
    );
  }

  void _calculateInstallment() {
    FocusScope.of(context).unfocus();

    String priceText = _carPriceCtrl.text.trim();
    String downText = _downPercentCtrl.text.trim();
    String interestText = _interestCtrl.text.trim();

    if (priceText.isEmpty) {
      _showWarningSnackBar('กรุณาป้อนราคารถ');
      return;
    }
    if (downText.isEmpty) {
      _showWarningSnackBar('กรุณาป้อนจำนวนเงินดาวน์');
      return;
    }
    if (interestText.isEmpty) {
      _showWarningSnackBar('กรุณาป้อนดอกเบี้ย');
      return;
    }

    double? carPrice = double.tryParse(priceText);
    double? downPercent = double.tryParse(downText);
    double? interestRate = double.tryParse(interestText);

    if (carPrice == null ||
        downPercent == null ||
        interestRate == null ||
        carPrice <= 0 ||
        downPercent < 0 ||
        interestRate < 0) {
      _showWarningSnackBar('กรุณาป้อนข้อมูลตัวเลขให้ถูกต้อง');
      return;
    }

    // สูตรคำนวณ
    double downPayment = carPrice * downPercent / 100;
    double financeAmount = carPrice - downPayment;
    double totalInterest =
        financeAmount * (interestRate / 100) * (_selectedMonths / 12);
    double monthlyPay = (financeAmount + totalInterest) / _selectedMonths;

    setState(() {
      _monthlyInstallment = monthlyPay;
    });
  }

  void _resetForm() {
    FocusScope.of(context).unfocus();
    ScaffoldMessenger.of(context).hideCurrentSnackBar();
    setState(() {
      _carPriceCtrl.clear();
      _downPercentCtrl.clear();
      _interestCtrl.clear();
      _selectedMonths = 24;
      _monthlyInstallment = null;
    });
  }

  @override
  void dispose() {
    _carPriceCtrl.dispose();
    _downPercentCtrl.dispose();
    _interestCtrl.dispose();
    super.dispose();
  }

  Widget _buildInputField({
    required TextEditingController controller,
    required String hintText,
  }) {
    return TextField(
      controller: controller,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: Colors.black54, fontSize: 14),
        filled: true,
        fillColor: Colors.white,
        contentPadding:
            const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Colors.black54),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Colors.black54),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(6),
          borderSide: const BorderSide(color: Color(0xFF04182B), width: 1.5),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFFAF6FC),
      appBar: AppBar(
        backgroundColor: const Color(0xFF04182B),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'คำนวณงวดรถ',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const Text(
              'คำนวณงวดรถ',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.black87,
              ),
            ),
            const SizedBox(height: 16),
            Center(
              child: Image.asset(
                'assets/images/payment.png',
                width: 110,
              ),
            ),
            const SizedBox(height: 20),

            // ราคารถ (บาท)
            const Text(
              'ราคารถ (บาท)',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            _buildInputField(
              controller: _carPriceCtrl,
              hintText: 'เช่น 1,299,990.00  879,000.00',
            ),
            const SizedBox(height: 14),

            // จำนวนเงินดาวน์ (%)
            const Text(
              'จำนวนเงินดาวน์ (%)',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            _buildInputField(
              controller: _downPercentCtrl,
              hintText: 'เช่น 15, 20',
            ),
            const SizedBox(height: 14),

            // ระยะเวลาผ่อน (เดือน)
            const Text(
              'ระยะเวลาผ่อน (เดือน)',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: _monthOptions.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 12,
                mainAxisSpacing: 10,
                childAspectRatio: 2.3,
              ),
              itemBuilder: (context, index) {
                int month = _monthOptions[index];
                bool isSelected = _selectedMonths == month;
                return ElevatedButton(
                  onPressed: () {
                    setState(() {
                      _selectedMonths = month;
                    });
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: isSelected
                        ? const Color(0xFF04182B)
                        : const Color(0xFFECECEC),
                    foregroundColor: isSelected ? Colors.white : Colors.black54,
                    elevation: isSelected ? 2 : 0,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  child: Text(
                    '$month',
                    style: const TextStyle(fontSize: 14),
                  ),
                );
              },
            ),
            const SizedBox(height: 14),

            // ดอกเบี้ย (ร้อยละต่อปี)
            const Text(
              'ดอกเบี้ย (ร้อยละต่อปี)',
              style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 6),
            _buildInputField(
              controller: _interestCtrl,
              hintText: 'เช่น 1.99, 2.89',
            ),
            const SizedBox(height: 20),

            // ปุ่มคำนวณ
            ElevatedButton(
              onPressed: _calculateInstallment,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF04182B),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'คำนวณ',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 10),

            // ปุ่มยกเลิก
            ElevatedButton(
              onPressed: _resetForm,
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFFFF5722),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 14),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text(
                'ยกเลิก',
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              ),
            ),

            // ส่วนแสดงผลค่างวดรถ
            if (_monthlyInstallment != null) ...[
              const SizedBox(height: 24),
              const Text(
                'ผลค่างวดรถ',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.black87,
                ),
              ),
              const SizedBox(height: 14),
              Container(
                padding:
                    const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
                decoration: BoxDecoration(
                  color: const Color(0xFF04182B),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Column(
                  children: [
                    const Text(
                      'ค่างวดรถ',
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      _monthlyInstallment!.toStringAsFixed(2),
                      style: const TextStyle(
                        fontSize: 34,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'บาท/เดือน',
                      style: TextStyle(fontSize: 14, color: Colors.white),
                    ),
                  ],
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
