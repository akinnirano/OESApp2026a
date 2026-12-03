/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */

/*import java.util.ArrayList;
* import java.util.List;
* import java.util.ListIterator;
 * @author User1
 */
public class Listiterator {
 public class static main (Strings a[]) {
 Listiterator<String> litr = null;
names.add("Shyam");
    names.add("JOhn");
    names.add("Paul");
    names.add("Tom");
    names.add("Kate");
    //Obtaining list iterator
    litr=names.listIterator();
 System.out.println("Traversing the list in forward direction:");
    while(litr.hasNext()){
       System.out.println(litr.next());
    }
    System.out.println("\nTraversing the list in backward direction:");
    while(litr.hasPrevious()){}
  System.out.println(litr.previous());
    }
  }  