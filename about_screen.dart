import 'package:flutter/material.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Giới thiệu'),
        backgroundColor: colorScheme.primary,
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // App Info Card
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(16),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  children: [
                    Icon(
                      Icons.eco,
                      size: 80,
                      color: colorScheme.primary,
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'Plant Disease Detection AI',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'Phiên bản 1.0.0',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Mission Section
            _buildSection(
              context,
              'Sứ mệnh',
              'Chúng tôi cam kết mang đến cho nông dân công cụ hiện đại nhất để bảo vệ '
              'cây trồng khỏi các bệnh tật. Bằng cách sử dụng trí tuệ nhân tạo, chúng tôi '
              'giúp phát hiện sớm và điều trị hiệu quả các bệnh cây trồng.',
              Icons.flag_outlined,
            ),
            
            const SizedBox(height: 20),
            
            // Technology Section
            _buildSection(
              context,
              'Công nghệ',
              'Ứng dụng sử dụng công nghệ học máy tiên tiến với mô hình được huấn luyện '
              'trên hàng triệu hình ảnh cây trồng. Độ chính xác của hệ thống đạt trên 90% '
              'cho hầu hết các loại bệnh phổ biến.',
              Icons.psychology,
            ),
            
            const SizedBox(height: 20),
            
            // Features Section
            _buildSection(
              context,
              'Tính năng chính',
              null,
              Icons.star,
              child: Column(
                children: [
                  _buildFeatureItem(
                    Icons.camera_alt,
                    'Chẩn đoán nhanh',
                    'Phân tích hình ảnh trong vài giây',
                  ),
                  _buildFeatureItem(
                    Icons.analytics,
                    'Độ chính xác cao',
                    'Sử dụng AI với độ chính xác > 90%',
                  ),
                  _buildFeatureItem(
                    Icons.healing,
                    'Hướng dẫn điều trị',
                    'Cung cấp phương pháp điều trị chi tiết',
                  ),
                  _buildFeatureItem(
                    Icons.history,
                    'Lưu trữ lịch sử',
                    'Theo dõi tiến trình điều trị',
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 20),
            
            // Impact Section
            _buildSection(
              context,
              'Tác động tích cực',
              'Ứng dụng đã giúp hàng ngàn nông dân trên toàn quốc phát hiện sớm và '
              'điều trị thành công các bệnh cây trồng, góp phần tăng năng suất và '
              'giảm thiểu tác động môi trường.',
              Icons.trending_up,
            ),
            
            const SizedBox(height: 20),
            
            // Team Section
            _buildSection(
              context,
              'Đội ngũ phát triển',
              'Được phát triển bởi đội ngũ các chuyên gia công nghệ thông tin và '
              'nông nghiệp hàng đầu, với mục tiêu số hóa ngành nông nghiệp Việt Nam.',
              Icons.group,
            ),
            
            const SizedBox(height: 32),
            
            // Statistics Cards
            Row(
              children: [
                Expanded(
                  child: _buildStatCard(
                    context,
                    '10,000+',
                    'Người dùng',
                    Icons.people,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    '50,000+',
                    'Dự đoán',
                    Icons.analytics,
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _buildStatCard(
                    context,
                    '92%',
                    'Độ chính xác',
                    Icons.verified,
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 32),
            
            // Contact Section
            Card(
              elevation: 2,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      'Liên hệ hỗ trợ',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: colorScheme.primary,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      children: [
                        Icon(Icons.email, color: colorScheme.primary),
                        const SizedBox(width: 12),
                        const Text('support@plantdiseaseai.com'),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      children: [
                        Icon(Icons.phone, color: colorScheme.primary),
                        const SizedBox(width: 12),
                        const Text('1900-123-456'),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      child: ElevatedButton.icon(
                        onPressed: () {
                          Navigator.pushNamed(context, '/contact');
                        },
                        icon: const Icon(Icons.contact_support),
                        label: const Text('Liên hệ ngay'),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: colorScheme.primary,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSection(
    BuildContext context,
    String title,
    String? content,
    IconData icon, {
    Widget? child,
  }) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: colorScheme.primary),
                const SizedBox(width: 12),
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: colorScheme.primary,
                  ),
                ),
              ],
            ),
            if (content != null) ...[
              const SizedBox(height: 12),
              Text(
                content,
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.5,
                  color: Colors.black87,
                ),
              ),
            ],
            if (child != null) ...[
              const SizedBox(height: 12),
              child,
            ],
          ],
        ),
      ),
    );
  }

  Widget _buildFeatureItem(IconData icon, String title, String description) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.primary.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(
              icon,
              color: Theme.of(context).colorScheme.primary,
              size: 20,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Text(
                  description,
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStatCard(
    BuildContext context,
    String number,
    String label,
    IconData icon,
  ) {
    final colorScheme = Theme.of(context).colorScheme;
    
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Icon(
              icon,
              color: colorScheme.primary,
              size: 32,
            ),
            const SizedBox(height: 8),
            Text(
              number,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: colorScheme.primary,
              ),
            ),
            Text(
              label,
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey.shade600,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
