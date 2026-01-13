import 'package:app5/pop.dart';
import 'package:app5/arrivals.dart';
import 'package:app5/details.dart';
import 'package:app5/header.dart';
import 'package:app5/salebannar.dart';
import 'package:flutter/material.dart';


class homeview extends StatelessWidget {
  const homeview({super.key});




  @override
  Widget build(BuildContext context) {
    return Scaffold(
    //   bottomNavigationBar:  BottomNavigationBar(
    //   currentIndex: 0,
    //   items: const [
    //     BottomNavigationBarItem(icon: Icon(Icons.home), label: ""),
    //     BottomNavigationBarItem(icon: Icon(Icons.shopping_bag), label: ""),
    //     BottomNavigationBarItem(icon: Icon(Icons.notifications), label: ""),
    //     BottomNavigationBarItem(icon: Icon(Icons.person), label: ""),
    //   ],
    // ),
    
  

 
      backgroundColor: const Color.fromARGB(255, 243, 242, 242),
      body: SafeArea(
        child: SingleChildScrollView(
          scrollDirection: Axis.vertical,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Mainheader(),
              const SizedBox(height: 20),
              salebannar('On Every Thing Today', 'get now', Colors.black),
              const SizedBox(height: 30),
              SectionHeader('New Arrivals'),
              const SizedBox(height: 20),
              arrivals(context),
              const SizedBox(height: 30),
              SectionHeader('Popular Items'),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => productdetail(
                        context,
                        'assets/images/sixsth.jpg',
                        'Nike',
                        'Bestest Men\'s Shoes',
                        '\$600.00',
                      ),
                    ),
                  );
                },
                child: popular_item(
                  'Nike',
                  'Bestest Men\'s Shoes',
                  'assets/images/sixsth.jpg',
                  '\$600.00',
                ),
              ),
              const SizedBox(height: 30),
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => productdetail(
                        context,
                        'assets/images/fifth.jpg',
                        '  Addidas',
                        '  DROPSET 4',
                        '\$145',
                      ),
                    ),
                  );
                },
                child: popular_item(
                  '  Addidas',
                  '  DROPSET 4',
                  'assets/images/fifth.jpg',
                  '\$145',
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}