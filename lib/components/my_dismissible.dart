import 'package:flutter/material.dart';

class MyDismissible extends StatelessWidget {
  final String postId;
  final Function(DismissDirection)? onDismissed;
  final Widget child;

  const MyDismissible({
    super.key,
    required this.postId,
    required this.onDismissed,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Dismissible(
      onDismissed: (direction) {
        onDismissed?.call(direction);
      },
      key: Key(postId),
      direction: DismissDirection.endToStart,
      background: Container(color: Colors.red, alignment: Alignment.center),
      confirmDismiss: (direction) async {
        return showDialog(
          context: context,
          builder: (context) {
            return AlertDialog(
              title: Text('Delete Post'),
              actions: [
                TextButton(
                  onPressed: () {
                    return Navigator.pop(context);
                  },
                  child: Text('Cancle'),
                ),
                TextButton(
                  onPressed: () => Navigator.of(context).pop(true),
                  child: Text("Delete"),
                ),
              ],
            );
          },
        );
      },
      child: child,
    );
  }
}
