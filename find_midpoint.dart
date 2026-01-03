class Node {
  int data;
  Node? next;

  Node(this.data);
}

Node? findMidpoint(Node? head) {
  if (head == null) return null;

  Node? slow = head;
  Node? fast = head;

  // Fast moves 2 steps, slow moves 1 step
  while (fast != null && fast.next != null) {
    slow = slow!.next;
    fast = fast.next!.next;
  }

  // Slow is at the midpoint
  return slow;
}

void main() {
  // Creating linked list: 10 -> 20 -> 30 -> 40 -> 50
  Node head = Node(10);
  head.next = Node(20);
  head.next!.next = Node(30);
  head.next!.next!.next = Node(40);
  head.next!.next!.next!.next = Node(50);

  Node? midpoint = findMidpoint(head);

  if (midpoint != null) {
    print("Midpoint of the linked list is: ${midpoint.data}");
  } else {
    print("The linked list is empty.");
  }
}
