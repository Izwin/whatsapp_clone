import 'dart:ui';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:whatsapp_clone/presentation/widgets/chat_tile.dart';

class ChatsPage extends StatelessWidget {
  static const String path = '/chats';

  const ChatsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        bottom: false,
        child: CustomScrollView(
          slivers: [
            SliverAppBar(
              backgroundColor: Colors.transparent,
              expandedHeight: 102,
              pinned: true,
              title: Row(
                children: [
                  IconButton(
                    onPressed: () {},
                    icon: Icon(CupertinoIcons.ellipsis),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withAlpha(40),
                      foregroundColor: Colors.white,
                      iconSize: 20,
                      padding: EdgeInsets.zero,
                      fixedSize: Size(34, 34),
                    ),
                  ),
                  Spacer(),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(CupertinoIcons.camera_fill),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.white.withAlpha(40),
                      foregroundColor: Colors.white,
                      iconSize: 20,
                      padding: EdgeInsets.zero,
                      fixedSize: Size(34, 34),
                    ),
                  ),
                  IconButton(
                    onPressed: () {},
                    icon: Icon(CupertinoIcons.add),
                    style: IconButton.styleFrom(
                      backgroundColor: Colors.green,
                      foregroundColor: Colors.black,
                      iconSize: 20,
                      padding: EdgeInsets.zero,
                      fixedSize: Size(34, 34),
                    ),
                  ),
                ],
              ),
              flexibleSpace: ClipRRect(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaY: 20, sigmaX: 20),
                  child: Container(
                    color: Colors.black.withAlpha(80),
                    child: Padding(
                      padding: const EdgeInsets.only(
                        top: 55,
                        left: 12,
                        right: 12,
                      ),
                      child: Text(
                        'Chats',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 32,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SliverAppBar(
              expandedHeight: 60,
              backgroundColor: Colors.transparent,
              flexibleSpace: FlexibleSpaceBar(
                background: Padding(
                  padding: EdgeInsetsGeometry.symmetric(horizontal: 12),
                  child: TextField(
                    decoration: InputDecoration(
                      hintText: 'Search',
                      filled: true,
                      fillColor: Colors.white.withAlpha(30),
                      isDense: true,
                      prefixIcon: Icon(
                        CupertinoIcons.search,
                        size: 25,
                        color: Colors.white.withAlpha(100),
                      ),
                      hintStyle: TextStyle(
                        color: Colors.white.withAlpha(100),
                        fontSize: 18,
                      ),
                      contentPadding: EdgeInsets.zero,
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(16),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),
                ),
              ),
            ),
            SliverList(
              delegate: SliverChildListDelegate([
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 24,
                    vertical: 10,
                  ),
                  child: Row(
                    children: [
                      Icon(
                        CupertinoIcons.archivebox,
                        color: Colors.white.withAlpha(110),
                      ),
                      SizedBox(width: 20),
                      Text(
                        'Archived',
                        style: TextStyle(
                          color: Colors.white.withAlpha(110),
                          fontSize: 18,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Divider(indent: 80, color: Colors.white.withAlpha(40)),
                ChatTile(
                  name: 'Mark',
                  message: 'Don\'t forget our meeting tomorrow',
                  time: '08:45',
                  isRead: true,
                  avatar: NetworkImage('https://i.pravatar.cc/150?img=6'),
                ),
                ChatTile(
                  name: 'Leo',
                  message: 'Can you send me the file?',
                  time: '04:20',
                  isRead: true,
                ),
                ChatTile(
                  name: 'Emily',
                  message: 'Thanks! That was helpful 😊',
                  time: '05:20',
                  isRead: false,
                ),
                ChatTile(
                  name: 'Anna',
                  message: 'Let\'s catch up soon!',
                  time: 'Fri',
                  avatar: NetworkImage('https://i.pravatar.cc/150?img=32'),
                  isRead: true,
                ),
                ChatTile(
                  name: 'David',
                  message: 'Sent you the invoice.',
                  time: 'Thu',
                  isRead: true,
                ),
                ChatTile(
                  name: '+1 (415) 937-6284',
                  message: 'Code review done.',
                  time: 'Wed',
                  avatar: NetworkImage('https://i.pravatar.cc/150?img=14'),
                  isRead: true,
                ),
                ChatTile(
                  name: 'Sophia',
                  message: 'That sounds perfect!',
                  time: 'Tue',
                  avatar: NetworkImage('https://i.pravatar.cc/150?img=28'),
                  isRead: true,
                ),
                ChatTile(
                  name: 'Jason',
                  message: 'I\'m driving, talk later',
                  time: 'Mon',
                  isRead: false,
                ),
                SizedBox(height: 80,)
              ]),
            ),
          ],
        ),
      ),
    );
  }
}
