import 'dart:io';
import 'book.dart';
import 'member.dart';
import 'library.dart';

void
main() async {
  Library lib = Library();

 lib.addBook(Book.named(
  title: "Harry Potter and the Sorcerer's Stone",
  author: "J.K. Rowling",
  genre: "Fantasy",
  isbn: "B1",
));

lib.addBook(Book.named(
  title: "1984",
  author: "George Orwell",
  genre: "Dystopian Fiction",
  isbn: "B2",
));

lib.addBook(Book.named(
  title: "To Kill a Mockingbird",
  author: "Harper Lee",
  genre: "Classic Fiction",
  isbn: "B3",
));

lib.addBook(Book.named(
  title: "The Alchemist",
  author: "Paulo Coelho",
  genre: "Philosophical Fiction",
  isbn: "B4",
));

lib.addBook(Book.named(
  title: "Wings of Fire",
  author: "A. P. J. Abdul Kalam",
  genre: "Autobiography",
  isbn: "B5",
));

lib.addBook(Book.named(
  title: "The Kite Runner",
  author: "Khaled Hosseini",
  genre: "Drama",
  isbn: "B6",
));

lib.addBook(Book.named(
  title: "Pride and Prejudice",
  author: "Jane Austen",
  genre: "Romantic Novel",
  isbn: "B7",
));

lib.addBook(Book.named(
  title: "The Great Gatsby",
  author: "F. Scott Fitzgerald",
  genre: "Classic Fiction",
  isbn: "B8",
));

lib.addBook(Book.named(
  title: "Sapiens: A Brief History of Humankind",
  author: "Yuval Noah Harari",
  genre: "Non-fiction",
  isbn: "B9",
));


  Member shanil = Member(
    "shanil",
    "M1",
  );
  Member suresh = Member(
    "suresh",
    "M2",
  );
  lib.addMember(
    shanil,
  );
  lib.addMember(
    suresh,
  );

  print(
    "Welcome to Library System",
  );
  stdout.write(
    "Enter role (admin/member): ",
  );
  String role =
      stdin.readLineSync()?.trim().toLowerCase() ??
      '';

  if (role ==
      'admin') {
    while (true) {
      print(
        "\nAdmin Menu:\n1. Add Book\n2. Add Member\n3. Show Books\n4. Show Borrowing Records\n5. Exit",
      );
      stdout.write(
        "Choose: ",
      );
      String choice =
          stdin.readLineSync() ??
          '';
      if (choice ==
          '1') {
        stdout.write(
          "Title: ",
        );
        String title =
            stdin.readLineSync() ??
            '';
        stdout.write(
          "Author: ",
        );
        String author =
            stdin.readLineSync() ??
            '';
        stdout.write(
          "Genre: ",
        );
        String genre =
            stdin.readLineSync() ??
            '';
        stdout.write(
          "ISBN: ",
        );
        String isbn =
            stdin.readLineSync() ??
            '';
        lib.addBook(
          Book(
            title,
            author,
            genre,
            isbn,
          ),
        );
      } else if (choice ==
          '2') {
        stdout.write(
          "Name: ",
        );
        String name =
            stdin.readLineSync() ??
            '';
        stdout.write(
          "ID: ",
        );
        String id =
            stdin.readLineSync() ??
            '';
        lib.addMember(
          Member(
            name,
            id,
          ),
        );
      } else if (choice ==
          '3') {
        lib.showBooks();
      } else if (choice ==
          '4') {
        lib.showBorrowingRecords();
      } else if (choice ==
          '5') {
        break;
      } else {
        print(
          "Invalid option",
        );
      }
    }
  } else if (role ==
      'member') {
    stdout.write(
      "Enter your Member ID: ",
    );
    String id =
        stdin.readLineSync() ??
        '';
    Member? member = lib.members.firstWhere(
      (
        m,
      ) =>
          m.id ==
          id,
      orElse: () => Member(
        "",
        "",
      ),
    );
    if (member.name.isEmpty) {
      print(
        "Member not found",
      );
      return;
    }

    while (true) {
      print(
        "\nMember Menu:\n1. Show Books\n2. Borrow Book\n3. Return Book\n4. Exit",
      );
      stdout.write(
        "Choose: ",
      );
      String choice =
          stdin.readLineSync() ??
          '';
      if (choice ==
          '1') {
        lib.showBooks();
      } else if (choice ==
          '2') {
        stdout.write(
          "Enter ISBN to borrow: ",
        );
        String isbn =
            stdin.readLineSync() ??
            '';
        Book? book = lib.books.firstWhere(
          (
            b,
          ) =>
              b.isbn ==
              isbn,
          orElse: () => Book(
            "",
            "",
            "",
            "",
          ),
        );
        if (book.title.isEmpty) {
          print(
            "Book not found",
          );
        } else {
          await member.borrowBook(
            book,
          );
          lib.borrowingRecords[member.id]?.add(
            book.isbn,
          );
        }
      } else if (choice ==
          '3') {
        stdout.write(
          "Enter ISBN to return: ",
        );
        String isbn =
            stdin.readLineSync() ??
            '';
        Book? book = lib.books.firstWhere(
          (
            b,
          ) =>
              b.isbn ==
              isbn,
          orElse: () => Book(
            "",
            "",
            "",
            "",
          ),
        );
        if (book.title.isEmpty) {
          print(
            "Book not found",
          );
        } else {
          await member.returnBook(
            book,
          );
          lib.borrowingRecords[member.id]?.remove(
            book.isbn,
          );
        }
      } else if (choice ==
          '4') {
        break;
      } else {
        print(
          "Invalid option",
        );
      }
    }
  } else {
    print(
      "Invalid role",
    );
  }

  print(
    "\nTotal books issued: ${Library.totalBooksIssued}",
  );
}
