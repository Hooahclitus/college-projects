import java.io.{File, PrintWriter}
import scala.io.{BufferedSource, Source}

val readFile = (file: String) => Source.fromFile(s"/Users/Bossy/Code/SQL/CS103 Project/$file")
val writeToFile = (ls: List[Object]) =>
  val pw = new PrintWriter(new File(s"/Users/Bossy/Code/SQL/CS103 Project/formatted_${ls.head}"))
  pw.write(ls.tail.mkString(",\n"))
  pw.close()

val apostWrap = (fld: String) => s"'$fld'"
val splitWrap = (fld: String) => fld.split(" ").toList.map(e => apostWrap(e)).mkString(",")
val splitAtTab = (fileName: String) => readFile(fileName).getLines.map(_.split("\t").toList)

// format copied office table
val formatOffice = (fileName: String) =>
  fileName :: (for (line <- splitAtTab(fileName)) yield
    line match
      case fld1 :: fld2 :: fld3 :: Nil => ("NULL", s"'$fld1'", fld2, fld3)
      case _ => Nil).toList

// format copied employee table
val formatEmployee = (fileName: String) =>
  fileName :: (for (line <- splitAtTab(fileName)) yield
    line match
      case fld1 :: fld2 :: fld3 :: Nil => ("NULL", splitWrap(fld1), fld2, apostWrap(fld3))
      case _ => Nil).toList

// format copied Borrow table
val formatBorrow = (fileName: String) =>
  fileName :: (for (line <- splitAtTab(fileName)) yield
    line match
      case fld1 :: fld2 :: fld3 :: fld4 :: fld5 :: Nil => ("NULL", apostWrap(fld1), apostWrap(fld2), splitWrap(fld3),
        fld4, apostWrap(fld5))
      case _ => Nil).toList

// format normalized Borrow table
val formatBorrowNormalized = (fileName: String) =>
  fileName :: (for (line <- splitAtTab(fileName)) yield
    line match
      case fld1 :: fld2 :: fld3 :: fld4 :: fld5 :: Nil => ("NULL", fld1, fld2, fld3, fld4, fld5)
      case _ => Nil).toList


writeToFile(formatOffice("office.txt"))
writeToFile(formatEmployee("employee.txt"))
writeToFile(formatBorrow("borrow.txt"))
writeToFile(formatBorrowNormalized("borrow_normalized.txt"))
