import 'package:flutter/material.dart';
import 'package:share_plus/share_plus.dart';
import 'task_screen.dart';
import 'profile_screen.dart';
import 'chat_screen.dart';

class VolunteerHomePage extends StatefulWidget {
  const VolunteerHomePage({super.key});

  @override
  State<VolunteerHomePage> createState() => _VolunteerHomePageState();
}

class _VolunteerHomePageState extends State<VolunteerHomePage> {
  int _selectedIndex = 0;
  double donationTotal = 12000;

  List<Map<String, String>> suggestedTasks = [
    {
      'title': 'Help with Community Garden',
      'description': 'Assist in planting and maintaining the community garden.',
    },
    {
      'title': 'Beach Cleanup',
      'description': 'Join others to clean up the local beach.',
    },
    {
      'title': 'Tutoring Kids',
      'description': 'Help kids with their schoolwork after school.',
    },
  ];

  List<Map<String, String>> currentTasks = [];
  List<Map<String, String>> completedTasks = [];

  void _openMockPaymentScreen() {
    showDialog(
      context: context,
      builder: (context) {
        String amount = '';
        return AlertDialog(
          title: const Text("Enter Donation Amount"),
          content: TextField(
            decoration: const InputDecoration(labelText: 'Amount (₹)'),
            keyboardType: TextInputType.number,
            onChanged: (val) => amount = val,
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                if (amount.isNotEmpty && double.tryParse(amount) != null) {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => MockPaymentScreen(
                        amount: double.parse(amount),
                        onPaymentComplete: (isSuccess) {
                          setState(() {
                            if (isSuccess) {
                              donationTotal += double.parse(amount);
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Donation Successful: ₹$amount")),
                              );
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text("Donation Failed")),
                              );
                            }
                          });
                        },
                      ),
                    ),
                  );
                } else {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text("Please enter a valid amount")),
                  );
                }
              },
              child: const Text("Proceed"),
            ),
          ],
        );
      },
    );
  }

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  void acceptTask() {
    if (suggestedTasks.isNotEmpty) {
      setState(() {
        currentTasks.add(suggestedTasks.removeAt(0));
      });
    }
  }

  void skipTask() {
    if (suggestedTasks.isNotEmpty) {
      setState(() {
        suggestedTasks.add(suggestedTasks.removeAt(0));
      });
    }
  }

  void completeTask(int index) {
    final completed = {
      'title': currentTasks[index]['title']!,
      'description': currentTasks[index]['description']!,
      'volunteer': 'You',
      'date': DateTime.now().toString().split(' ')[0],
    };
    setState(() {
      completedTasks.add(completed);
      currentTasks.removeAt(index);
    });
  }

  void addTask(String title, String description) {
    if (title.isEmpty || description.isEmpty) return;
    setState(() {
      suggestedTasks.add({'title': title, 'description': description});
    });
  }

  Widget buildHomeContent() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text("Suggested Tasks", style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
        const SizedBox(height: 16),
        if (suggestedTasks.isNotEmpty)
          buildSuggestedCard()
        else
          const Text("No more suggested tasks."),
        const SizedBox(height: 30),
        buildJoinTeamSection(),
        const SizedBox(height: 30),
        const Text("Current Tasks", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        if (currentTasks.isNotEmpty)
          buildCurrentTasks()
        else
          const Text("No current tasks."),
        const SizedBox(height: 30),
        const Text("History", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        if (completedTasks.isNotEmpty)
          ...(
              completedTasks.length <= 3
                  ? completedTasks
                  : completedTasks.sublist(completedTasks.length - 3)
          ).map((task) => buildHistoryCard(
            task['title']!,
            task['volunteer']!,
            task['date']!,
          ))
        else
          const Text("No tasks completed yet."),
        const SizedBox(height: 30),
        buildDonationSection(),
        const SizedBox(height: 30),
        buildShareCommunitySection(),
        const SizedBox(height: 30),
        buildCommunityImpactSection(),
      ],
    );
  }

  Widget buildSuggestedCard() {
    final task = suggestedTasks.first;
    return Card(
      color: Colors.orange[100],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Title", style: TextStyle(fontWeight: FontWeight.w600)),
            Text(task['title']!, style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 10),
            const Text("Description", style: TextStyle(fontWeight: FontWeight.w600)),
            Text(task['description']!),
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(onPressed: acceptTask, child: const Text("Accept")),
                TextButton.icon(
                  onPressed: skipTask,
                  icon: const Icon(Icons.swipe_down),
                  label: const Text("Skip"),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget buildCurrentTasks() {
    return SizedBox(
      height: 180,
      child: PageView.builder(
        itemCount: currentTasks.length,
        itemBuilder: (context, index) {
          final task = currentTasks[index];
          return Card(
            color: Colors.purple[100],
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            margin: const EdgeInsets.only(right: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(task['title']!, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  const SizedBox(height: 6),
                  Text(task['description']!),
                  const SizedBox(height: 10),
                  ElevatedButton(
                    onPressed: () => completeTask(index),
                    child: const Text("Mark as Done"),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  Widget buildHistoryCard(String title, String volunteerName, String date) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Card(
        color: Colors.blue[100],
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          child: Row(
            children: [
              const CircleAvatar(
                radius: 20,
                backgroundImage: NetworkImage("https://i.pravatar.cc/300"),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    Text("Completed by $volunteerName on $date", style: const TextStyle(fontSize: 13)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: const Text("Done", style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget buildJoinTeamSection() {
    final List<String> teamAvatars = List.generate(
      10,
          (index) => "https://i.pravatar.cc/150?img=${index + 1}",
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text("Join the Team 🤝", style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        SizedBox(
          height: 70,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: teamAvatars.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  showDialog(
                    context: context,
                    builder: (_) => AlertDialog(
                      title: const Text("Team Member Info"),
                      content: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          CircleAvatar(
                            radius: 40,
                            backgroundImage: NetworkImage(teamAvatars[index]),
                          ),
                          const SizedBox(height: 12),
                          Text("Volunteer #${index + 1}", style: const TextStyle(fontWeight: FontWeight.bold)),
                          const SizedBox(height: 6),
                          const Text("Active community helper."),
                        ],
                      ),
                      actions: [
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text("Close"),
                        )
                      ],
                    ),
                  );
                },
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 6),
                  child: CircleAvatar(
                    radius: 30,
                    backgroundImage: NetworkImage(teamAvatars[index]),
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget buildDonationSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Card(
          color: Colors.green[100],
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text("Support with a Donation 💛",
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                const SizedBox(height: 8),
                const Text("Can't volunteer right now? Donate to help improve local lives."),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _openMockPaymentScreen,
                  child: const Text("Donate Now"),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          color: Colors.green[50],
          child: ListTile(
            leading: const Icon(Icons.favorite, color: Colors.red),
            title: const Text("Your donation will help improve lives of the needy in your area."),
          ),
        ),
        const SizedBox(height: 12),
        Card(
          color: Colors.green[50],
          child: ListTile(
            leading: const Icon(Icons.share, color: Colors.orange),
            title: const Text("Even if you can't donate, invite others to help out!"),
          ),
        ),
      ],
    );
  }

  Widget buildShareCommunitySection() {
    return Card(
      color: Colors.yellow[100],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: const Icon(Icons.share, color: Colors.black),
        title: const Text("Share Kind Connect with friends & family"),
        trailing: ElevatedButton(
          onPressed: () {
            Share.share("Join me on Kind Connect – a platform to volunteer & support the community! kindconnect.app/join");
          },
          child: const Text("Share"),
        ),
      ),
    );
  }

  Widget buildCommunityImpactSection() {
    return Card(
      color: Colors.teal[50],
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text("Community Impact 🌍",
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            const Text("- 42 Volunteers Joined by You"),
            const Text("- 75 Tasks Completed"),
            Text("- ₹${donationTotal.toInt()} Donated in Total"),
          ],
        ),
      ),
    );
  }

  Widget _getOtherScreen(int index) {
    switch (index) {
      case 1:
        return TaskScreen(
          suggestedTasks: suggestedTasks,
          currentTasks: currentTasks,
          completedTasks: completedTasks,
        );
      case 2:
        return const ProfileScreen();
      case 3:
        return const ChatScreen();
      default:
        return const Center(child: Text("Invalid Tab"));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: _selectedIndex == 0
          ? AppBar(
        title: const Text(
          "Good Morning, Volunteer 👋",
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Colors.black87),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: [
          IconButton(
            icon: const Icon(Icons.forum_outlined, color: Colors.black87),
            onPressed: () => setState(() => _selectedIndex = 3),
          ),
        ],
      )
          : null,
      body: _selectedIndex == 0 ? buildHomeContent() : _getOtherScreen(_selectedIndex),
      floatingActionButton: _selectedIndex == 0
          ? FloatingActionButton(
        child: const Icon(Icons.add),
        onPressed: () {
          showDialog(
            context: context,
            builder: (context) {
              String title = '';
              String desc = '';
              return AlertDialog(
                title: const Text("Add Task"),
                content: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    TextField(
                      decoration: const InputDecoration(labelText: 'Title'),
                      onChanged: (val) => title = val,
                    ),
                    TextField(
                      decoration: const InputDecoration(labelText: 'Description'),
                      onChanged: (val) => desc = val,
                    ),
                  ],
                ),
                actions: [
                  TextButton(
                    onPressed: () {
                      if (title.isNotEmpty && desc.isNotEmpty) {
                        addTask(title, desc);
                        Navigator.pop(context);
                      }
                    },
                    child: const Text("Add"),
                  ),
                ],
              );
            },
          );
        },
      )
          : null,
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        selectedItemColor: Colors.orange,
        unselectedItemColor: Colors.grey,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
          BottomNavigationBarItem(icon: Icon(Icons.assignment), label: 'Tasks'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Profile'),
          BottomNavigationBarItem(icon: Icon(Icons.forum), label: 'Chat'),
        ],
      ),
    );
  }
}

class MockPaymentScreen extends StatefulWidget {
  final double amount;
  final Function(bool) onPaymentComplete;

  const MockPaymentScreen({super.key, required this.amount, required this.onPaymentComplete});

  @override
  State<MockPaymentScreen> createState() => _MockPaymentScreenState();
}

class _MockPaymentScreenState extends State<MockPaymentScreen> {
  String _selectedMethod = 'Card';
  final TextEditingController _cardNumberController = TextEditingController();
  final TextEditingController _expiryController = TextEditingController();
  final TextEditingController _cvvController = TextEditingController();
  final TextEditingController _upiIdController = TextEditingController();

  void _processPayment() {
    bool isSuccess = false;

    // Mock validation logic
    if (_selectedMethod == 'Card') {
      // Simulate success for test card number like Razorpay's
      if (_cardNumberController.text == '4111111111111111' &&
          _expiryController.text.length == 5 &&
          _cvvController.text.length == 3) {
        isSuccess = true;
      }
    } else if (_selectedMethod == 'UPI') {
      // Simulate success for test UPI ID like Razorpay's
      if (_upiIdController.text == 'success@razorpay') {
        isSuccess = true;
      }
    } else if (_selectedMethod == 'Wallet') {
      // Simulate success randomly for wallet
      isSuccess = true;
    }

    widget.onPaymentComplete(isSuccess);
    Navigator.pop(context);
  }

  @override
  void dispose() {
    _cardNumberController.dispose();
    _expiryController.dispose();
    _cvvController.dispose();
    _upiIdController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Payment"),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text("Pay ₹${widget.amount.toInt()}", style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            const Text("Select Payment Method", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
            const SizedBox(height: 8),
            DropdownButton<String>(
              value: _selectedMethod,
              isExpanded: true,
              items: ['Card', 'UPI', 'Wallet'].map((String method) {
                return DropdownMenuItem<String>(
                  value: method,
                  child: Text(method),
                );
              }).toList(),
              onChanged: (value) {
                setState(() {
                  _selectedMethod = value!;
                });
              },
            ),
            const SizedBox(height: 16),
            if (_selectedMethod == 'Card') ...[
              TextField(
                controller: _cardNumberController,
                decoration: const InputDecoration(labelText: 'Card Number', hintText: '4111111111111111'),
                keyboardType: TextInputType.number,
                maxLength: 16,
              ),
              Row(
                children: [
                  Expanded(
                    child: TextField(
                      controller: _expiryController,
                      decoration: const InputDecoration(labelText: 'Expiry (MM/YY)', hintText: '12/26'),
                      keyboardType: TextInputType.datetime,
                      maxLength: 5,
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: TextField(
                      controller: _cvvController,
                      decoration: const InputDecoration(labelText: 'CVV', hintText: '123'),
                      keyboardType: TextInputType.number,
                      maxLength: 3,
                      obscureText: true,
                    ),
                  ),
                ],
              ),
            ] else if (_selectedMethod == 'UPI') ...[
              TextField(
                controller: _upiIdController,
                decoration: const InputDecoration(labelText: 'UPI ID', hintText: 'success@razorpay'),
              ),
            ] else if (_selectedMethod == 'Wallet') ...[
              const Text("Selected Wallet: Paytm (Mock)"),
              const SizedBox(height: 8),
              const Text("Click Pay to simulate wallet payment."),
            ],
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: _processPayment,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                backgroundColor: Colors.green,
              ),
              child: const Text("Pay Now"),
            ),
          ],
        ),
      ),
    );
  }
}