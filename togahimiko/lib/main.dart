import 'dart:math';
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: AboutPage(),
    );
  }
}

class AboutPage extends StatelessWidget {
  const AboutPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('渡我被身子'),
        backgroundColor: const Color.fromARGB(255, 241, 237, 160),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: const [
              Profile(),
              SizedBox(height: 20),
              QuoteSection(),
              SizedBox(height: 20),
              ProfileSection(),
              SizedBox(height: 20),
              TagSection(),
              SizedBox(height: 20),
              GallerySection(),
              SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

class Profile extends StatelessWidget {
  const Profile({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        Container(
          height: 220,
          width: double.infinity,
          color: const Color.fromARGB(255, 252, 255, 228),
        ),
        Column(
          children: const [
            CircleAvatar(
              radius: 60,
              backgroundColor: Color.fromARGB(255, 243, 244, 202),
              backgroundImage: AssetImage('assets/profile.png'),
            ),
            SizedBox(height: 10),
            Text(
              '渡我被身子',
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            Text(
              'Toga Himiko',
              style: TextStyle(fontSize: 16, color: Colors.grey),
            ),
          ],
        ),
      ],
    );
  }
}

class QuoteSection extends StatelessWidget {
  const QuoteSection({super.key});

  Widget quoteCard(String quote) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 253, 240),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          const Icon(Icons.favorite, color: Colors.red),
          const SizedBox(width: 10),
          Expanded(child: Text(quote, style: const TextStyle(fontSize: 16))),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SizedBox(height: 10),
          SizedBox(
            height: 80,
            child: PageView(
              children: [
                quoteCard('我很正常啊！'),
                quoteCard(
                  '我是渡我被身子。我就是照著自己的喜好生活、去愛。\n這就是我的人生。就只是一個普通的女孩！\n帶著世界上最可愛的笑容',
                ),
                quoteCard('喜歡一個人，不就是想更靠近他嗎？'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ProfileSection extends StatelessWidget {
  const ProfileSection({super.key});

  Widget infoRow(IconData icon, String label, String value) {
    return Row(
      children: [
        Icon(icon, color: const Color.fromARGB(255, 0, 0, 0)),
        const SizedBox(width: 8),
        Text('$label: ', style: const TextStyle(fontWeight: FontWeight.bold)),
        Text(value),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '個人檔案',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            infoRow(Icons.person, '姓名', 'とがひみこ'),
            const SizedBox(height: 8),
            infoRow(Icons.flash_on, '個性', '變身'),
            const SizedBox(height: 8),
            infoRow(Icons.cake, '生日', '8/7'),
            const SizedBox(height: 8),
            infoRow(Icons.group, '所屬團體', '敵聯盟'),
          ],
        ),
      ),
    );
  }
}

class TagSection extends StatefulWidget {
  const TagSection({super.key});

  @override
  State<TagSection> createState() => _TagSectionState();
}

class _TagSectionState extends State<TagSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  final List<String> _tags = const ['虎牙', '丸子頭', '水手服', '病嬌', '嗜血'];
  final List<double> _phases = const [0.0, 0.9, 1.8, 2.7, 3.6];

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Widget tag(String text, double offsetY) {
    return Transform.translate(
      offset: Offset(0, offsetY),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 233, 199, 9),
          borderRadius: BorderRadius.circular(20),
          boxShadow: const [
            BoxShadow(
              color: Color.fromARGB(40, 0, 0, 0),
              blurRadius: 8,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Text(
          text,
          style: const TextStyle(fontWeight: FontWeight.w600),
        ),
      ),
    );
  }

  double _bubbleOffset(double phase) {
    final progress = _controller.value * 2 * 3.1415926535;
    return 4 * sin(progress + phase);
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '萌點',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            AnimatedBuilder(
              animation: _controller,
              builder: (context, child) {
                return Wrap(
                  spacing: 10,
                  runSpacing: 10,
                  children: List.generate(_tags.length, (index) {
                    return tag(_tags[index], _bubbleOffset(_phases[index]));
                  }),
                );
              },
            ),
          ],
        ),
      ),
    );
  }
}

class GallerySection extends StatelessWidget {
  const GallerySection({super.key});

  Future<void> openSourceUrl() async {
    final uri = Uri.parse(
      'https://forum.gamer.com.tw/Co.php?bsn=46236&sn=11258',
    );
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('Could not launch $uri');
    }
  }

  void showGalleryDialog(
    BuildContext context, {
    required String imagePath,
    required String title,
    required String story,
  }) {
    showDialog(
      context: context,
      builder: (context) {
        return Dialog(
          insetPadding: const EdgeInsets.all(20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          child: SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Center(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(16),
                      child: SizedBox(
                        width: 220,
                        height: 280,
                        child: Image.asset(imagePath, fit: BoxFit.contain),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  if (title.isNotEmpty) ...[
                    Text(
                      title,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                  ],

                  if (story.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    const Text(
                      '故事',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      story,
                      style: const TextStyle(fontSize: 15, height: 1.6),
                    ),
                  ],
                  const SizedBox(height: 18),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton(
                      onPressed: () => Navigator.pop(context),
                      child: const Text('關閉'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget imageCard(
    BuildContext context, {
    required String assetPath,
    required String title,
    required String description,
    required String story,
  }) {
    return GestureDetector(
      onTap: () {
        showGalleryDialog(
          context,
          imagePath: assetPath,
          title: title,
          story: story,
        );
      },
      child: Padding(
        padding: const EdgeInsets.all(6),
        child: SizedBox(
          width: 120,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: AspectRatio(
              aspectRatio: 3 / 4,
              child: Container(
                color: Colors.black12,
                child: Image.asset(assetPath, fit: BoxFit.contain),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget galleryPage(BuildContext context, List<Map<String, String>> items) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardWidth = (constraints.maxWidth - 24) / 5;

        return Row(
          children: items.map((item) {
            return SizedBox(
              width: cardWidth,
              child: imageCard(
                context,
                assetPath: item['assetPath']!,
                title: item['title'] ?? '',
                description: item['description'] ?? '',
                story: item['story'] ?? '',
              ),
            );
          }).toList(),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final galleryItems = [
      {'assetPath': 'assets/2.png'},
      {'assetPath': 'assets/Toga_Himiko.png'},
      {
        'assetPath': 'assets/wuuWpwp.jpg',
        'title': '初次相遇',
        'story': '渡我表示想用小xx作為暱稱以稱呼自己的朋友',
      },
      {
        'assetPath': 'assets/HnE4Qon.jpg',
        'title': '表達喜歡的方式',
        'story': '渡我並直言 自己表達喜歡的方式就是去變成對方 而這份心情是難以控制的',
      },
      {
        'assetPath': 'assets/wO8TQ3n.jpg',
        'title': '敵意的產生',
        'story': '因為twice的死而萌發對英雄方明確的敵意與質疑(為何他就必須死而不是被拯救)',
      },
      {'assetPath': 'assets/xzAh3ji.jpg', 'story': '聽見小茶子會救她 開心到提前解除變身'},
      {
        'assetPath': 'assets/jS9ldzB.jpg',
        'story':
            '從しまっとく(好好收在心底)這段對白中 更可看出渡我渴求獲得小茶子認同的熱切心願\n——希望跟她喜歡上同一人的小茶子能對她說出我們是一樣的',
      },
      {
        'assetPath': 'assets/4lrOBdr.jpg',
        'title': '無法相容',
        'story': '只要渡我的血液還在為她奔馳\n她就無法相容於這個社會',
      },
      {
        'assetPath': 'assets/ABgRDg7.jpg',
        'title': '小茶子的反省',
        'story': '小茶子反省自己當時只是將自身的理所當然甩在對方臉上而已 而沒有去傾聽去瞭解對方的理所當然是什麼',
      },
      {
        'assetPath': 'assets/hKMjSWd.jpg',
        'story': '渡我直接叫眼前這位「英雄」消失吧\n對比 *註 渡我不希望那個「小茶子」不在的未來',
      },
      {
        'assetPath': 'assets/TvXqdea.jpg',
        'story': '在歷經了敵意和斷念後的渡我 正式成為了所謂的敵人\n暗示著災難性的破壞 往往是由互相傷害和不去理解所鋪陳而出',
      },
      {
        'assetPath': 'assets/1noBLHF.jpg',
        'story':
            'Twice的技能名原為悲傷遊行 渡我使用時則是變為悲傷的死亡遊行\n彷彿是指一旦渡我變身的時效過後 此時twice將會從世上真正的消失離去',
      },
      {
        'assetPath': 'assets/1P0NnIy.jpg',
        'title': '最後的對話',
        'story': '然而 小茶子已經不願再與渡我失散了 現在的她 也希望能和渡我好好談戀愛話題啊',
      },
      {
        'assetPath': 'assets/rthjDRZ.jpg',
        'story':
            '渡我認為一切都已經太遲了，在這裡已不存在那個為了自己的喜歡而拼上所有的戀愛少女。\n你也不是我的朋友「小茶子」 而只是一介「英雄」罷了，以身分劃分界線並拒絕與小茶子溝通，但也正是因為此時渡我已不再是純粹為實踐自己的喜歡而使用個性',
      },
      {
        'assetPath': 'assets/MHYIFRY.jpg',
        'story': '我願意獻上一生的血\n希望你能再和我聊聊戀愛話題\n這是第一次 小茶子也以渡我喜愛的暱稱 稱呼她為ヒミコちゃん',
      },
      {
        'assetPath': 'assets/iCiL6Hz.jpg',
        'story':
            '這樣的小茶子真是怪啊\n這份奇怪正呼應了 *註 中小茶子對綠谷的回應\n——這樣啊 那我們是一樣的呢\n這也代表著小茶子希望能重拾渡我笑容的努力和心願 確實地透過告訴渡我「我們一樣!」 而傳達給了渡我 也正是這份「多餘」讓渡我被拯救了',
      },
      {
        'assetPath': 'assets/HIyjhBQ.jpg',
        'title': '理解',
        'story': '渡我此時利用變身去輸血的方法\n正是twice奉獻自身血液只是希望喜歡的人能活下去的那份心意',
      },
      {
        'assetPath': 'assets/UxnE9x9.jpg',
        'story':
            '在左方這格 渡我獻血的過程中，渡我的左臉是變身成小茶子的模樣，但右臉是因為使用個性的副作用而難以維持住這次的變身\n左臉頰旁的台詞  呼應著其實原本是小茶子先提出願意獻血而右臉頰旁的台詞  則是渡我自身的真心──我會「全部」給你',
      },
      {
        'assetPath': 'assets/XjXHvNE.jpg',
        'story':
            '躺下後的渡我 握著的是綠谷在聖誕晚會交給小茶子的歐爾麥特周邊商品。原本渡我是用搶的 並於被小茶子拒絕理解後將它置於地上，但現在渡我寶貴地握著它 彷彿是在為小茶子的戀情注入祈願一般',
      },
    ];

    final pages = <List<Map<String, String>>>[];
    for (int i = 0; i < galleryItems.length; i += 5) {
      final end = (i + 5 < galleryItems.length) ? i + 5 : galleryItems.length;
      pages.add(galleryItems.sublist(i, end));
    }

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            '相簿',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 180,
            child: PageView.builder(
              itemCount: pages.length,
              itemBuilder: (context, index) {
                return galleryPage(context, pages[index]);
              },
            ),
          ),
          const SizedBox(height: 10),
          const Text(
            '圖文來源',
            style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 4),
          GestureDetector(
            onTap: () async {
              await openSourceUrl();
            },
            child: const Text(
              'https://forum.gamer.com.tw/Co.php?bsn=46236&sn=11258',
              style: TextStyle(
                fontSize: 12,
                color: Colors.blueGrey,
                decoration: TextDecoration.underline,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
