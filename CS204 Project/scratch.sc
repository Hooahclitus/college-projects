import java.io.PrintWriter
import java.io.File
import java.text.SimpleDateFormat
import scala.io.Source

val readFile = (fileName: String) =>
  Source.fromFile(s"/Users/Bossy/Code/SQL/CS204 Project/$fileName")

val writeFile = (fileName: String, processedFile: String) =>
  val pw = new PrintWriter(new File(s"/Users/Bossy/Code/SQL/CS204 Project/$fileName"))
  pw.write(processedFile)
  pw.close()

val processFile = (fileName: String, func: List[String] => Object) =>
  (for (line <- readFile(fileName).getLines.map(_.split("\t").toList))
    yield s"${func(line)}").mkString(",\n")

// process copied authors table
val formatAuthor = (str: List[String]) =>
  str match
    case fld1 :: fld2 :: fld3 :: fld4 :: Nil => (fld1, s"'$fld2'", s"'$fld3'", s"'$fld4'")
    case _ => Nil

val author: Unit = writeFile("processed_author.txt", processFile("author.txt", formatAuthor))

// process copied books table
val formatBook = (str: List[String]) =>
  str match
    case fld1 :: fld2 :: fld3 :: fld4 :: Nil => (fld1, s"'$fld2'", fld3, s"'$fld4'")
    case _ => Nil

val book: Unit = writeFile("processed_book.txt", processFile("book.txt", formatBook))

// process copied clients table
val formatClient = (str: List[String]) =>
  str match
    case fld1 :: fld2 :: fld3 :: fld4 ::fld5 :: Nil => (fld1, s"'$fld2'", s"'$fld3'", fld4, s"'$fld5'")
    case _ => Nil

val client: Unit = writeFile("processed_client.txt", processFile("client.txt", formatClient))

// process copied borrowers table
val formatBorrower = (str: List[String]) =>
  val inputFormat = new SimpleDateFormat("dd/MM/yyyy")
  val outputFormat = new SimpleDateFormat("yyyy.MM.dd")

  str match
    case fld1 :: fld2 :: fld3 :: fld4 :: Nil => (fld1, fld2, fld3, s"'${outputFormat.format(inputFormat.parse(fld4))}'")
    case _ => Nil

val borrower: Unit = writeFile("processed_borrower.txt", processFile("borrower.txt", formatBorrower))
