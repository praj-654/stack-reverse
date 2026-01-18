/******************************************************************************

                            Online Java Compiler.
                Code, Compile, Run and Debug java program online.
Write your code in this editor and press "Run" button to execute it.

*******************************************************************************/
import java.util.Stack;
public class Main
{
    public static void help(Stack<Integer>st)
    {
        if(st.isEmpty())
        {
            return;
        }
        int top=st.pop();
        help(st);
        insert(st,top);
    }
    public static void insert(Stack<Integer>st,int value)
    {
        if(st.isEmpty())
        {
            st.push(value);
            return;
        }
        int top=st.pop();
        insert(st,value);
        st.push(top);
    }
	public static void main(String[] args) {
	  Stack<Integer>st=new Stack<>();
	  st.push(8);
	  st.push(11);
	  st.push(9);
	  st.push(10);
	  st.push(15);
	  st.push(2);
	  st.push(3);
	 help(st);
	  while(!st.isEmpty())
	  {
	      System.out.println(st.pop());
	  }
	}
}
