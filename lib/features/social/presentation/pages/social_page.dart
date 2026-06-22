import 'package:flutter/material.dart';

class SocialPage extends StatelessWidget {
  const SocialPage({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        appBar: AppBar(
          title: const Text('Comunidad Social', style: TextStyle(fontWeight: FontWeight.bold)),
          bottom: const TabBar(
            indicatorColor: Color(0xFFFFC107),
            labelColor: Color(0xFFFFC107),
            unselectedLabelColor: Colors.grey,
            tabs: [
              Tab(text: 'Todos'),
              Tab(text: 'Mis Predicciones'),
              Tab(text: 'Siguiendo'),
            ],
          ),
        ),
        body: const TabBarView(
          children: [
            _SocialFeed(),
            Center(child: Text('Tus predicciones publicadas')),
            Center(child: Text('Publicaciones de a quienes sigues')),
          ],
        ),
      ),
    );
  }
}

class _SocialFeed extends StatelessWidget {
  const _SocialFeed();

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.symmetric(vertical: 16),
      children: [
        _buildDiscoveryCarousel(),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Text(
            'Publicaciones Recientes',
            style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white),
          ),
        ),
        _buildPostCard(
          username: 'gmqhmrop1f7d',
          rank: 'Rookie',
          time: 'hace 4m',
          isPending: true,
          content: 'Sureeee',
          league: 'First Division',
          match: 'Cork City - Treaty United',
          pick: '1X',
          likes: 1,
          comments: 1,
        ),
        _buildPostCard(
          username: 'pro_tipster99',
          rank: 'VIP',
          time: 'hace 2h',
          isPending: false,
          isWon: true,
          content: 'Gran valor en esta cuota.',
          league: 'Premier League',
          match: 'Arsenal - Chelsea',
          pick: 'Over 2.5',
          likes: 45,
          comments: 12,
        ),
      ],
    );
  }

  Widget _buildDiscoveryCarousel() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Icon(Icons.person_add_alt_1, color: Colors.white),
              SizedBox(width: 8),
              Text(
                'Personas que quizás quieras seguir',
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Colors.white),
              ),
            ],
          ),
        ),
        SizedBox(
          height: 220,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 8),
            children: [
              _buildSuggestedUserCard('ZA', 'Zabron123', '1.5K seguidores'),
              _buildSuggestedUserCard('DI', 'Dieudonné', '1.4K seguidores'),
              _buildSuggestedUserCard('DK', 'dishikideiwei', '4.5K seguidores'),
            ],
          ),
        ),
        const SizedBox(height: 16),
      ],
    );
  }

  Widget _buildSuggestedUserCard(String initials, String username, String followers) {
    return Container(
      width: 140,
      margin: const EdgeInsets.symmetric(horizontal: 8),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2541),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          CircleAvatar(
            radius: 30,
            backgroundColor: Colors.blueAccent,
            child: Text(initials, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 20)),
          ),
          const SizedBox(height: 12),
          Text(
            username,
            style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 4),
          Text(
            followers,
            style: const TextStyle(color: Colors.grey, fontSize: 10),
          ),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
              icon: const Icon(Icons.person_add, size: 16, color: Colors.white),
              label: const Text('Seguir', style: TextStyle(color: Colors.white, fontSize: 12)),
              onPressed: () {},
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPostCard({
    required String username,
    required String rank,
    required String time,
    required bool isPending,
    bool isWon = false,
    required String content,
    required String league,
    required String match,
    required String pick,
    required int likes,
    required int comments,
  }) {
    Color rankColor = rank == 'VIP' ? const Color(0xFFFFC107) : const Color(0xFF00E676);
    
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF1C2541),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Header Post
          Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: Colors.blueAccent,
                  child: Text(username.substring(0, 2).toUpperCase(), style: const TextStyle(color: Colors.white)),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Text(username, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                          const SizedBox(width: 4),
                          const Icon(Icons.verified, color: Colors.blue, size: 14),
                        ],
                      ),
                      Row(
                        children: [
                          Text(time, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                          const SizedBox(width: 8),
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                            decoration: BoxDecoration(
                              color: rankColor.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                              border: Border.all(color: rankColor),
                            ),
                            child: Text(rank, style: TextStyle(color: rankColor, fontSize: 10, fontWeight: FontWeight.bold)),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                  decoration: BoxDecoration(
                    color: isPending 
                        ? const Color(0xFFFFC107).withOpacity(0.2) 
                        : (isWon ? const Color(0xFF00E676).withOpacity(0.2) : Colors.red.withOpacity(0.2)),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(
                      color: isPending 
                          ? const Color(0xFFFFC107) 
                          : (isWon ? const Color(0xFF00E676) : Colors.red),
                    ),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        isPending ? Icons.pending : (isWon ? Icons.check_circle : Icons.cancel), 
                        color: isPending ? const Color(0xFFFFC107) : (isWon ? const Color(0xFF00E676) : Colors.red), 
                        size: 12
                      ),
                      const SizedBox(width: 4),
                      Text(
                        isPending ? 'Esperando' : (isWon ? 'Ganado' : 'Perdido'),
                        style: TextStyle(
                          color: isPending ? const Color(0xFFFFC107) : (isWon ? const Color(0xFF00E676) : Colors.red),
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          const Divider(height: 1, color: Color(0xFF0B132B)),
          
          // Match Info
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Icon(Icons.sports_soccer, size: 14, color: Colors.grey),
                    const SizedBox(width: 8),
                    Text(league, style: const TextStyle(color: Colors.grey, fontSize: 12)),
                  ],
                ),
                const SizedBox(height: 8),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(match, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: const Color(0xFF0B132B),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Text(pick, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                    ),
                  ],
                ),
              ],
            ),
          ),

          // User Content
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Text(content, style: const TextStyle(color: Colors.white)),
          ),
          const SizedBox(height: 16),

          // Action Buttons
          Padding(
            padding: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
            child: Row(
              children: [
                _buildActionButton(Icons.favorite_border, '$likes Me gusta'),
                const SizedBox(width: 12),
                _buildActionButton(Icons.chat_bubble_outline, 'Comentar · $comments'),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildActionButton(IconData icon, String text) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: const Color(0xFF0B132B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Icon(icon, color: Colors.grey, size: 16),
          const SizedBox(width: 8),
          Text(text, style: const TextStyle(color: Colors.grey, fontSize: 12)),
        ],
      ),
    );
  }
}
