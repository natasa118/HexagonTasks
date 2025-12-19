using System.Threading.Tasks;

class Numbers{
    static async Task Main(string[] args){
        
        string filePath = "numbers.txt";
        double sum = 0;

        if (!File.Exists(filePath))
        {
            Console.WriteLine("File does not exist");
            return;
        }
        string file = await File.ReadAllTextAsync(filePath);
        string [] parts = file.Split( [' ', '\n'] );
        foreach(string part in parts)
        {
        double number;
        bool isNumber = double.TryParse(part, out number);
            if (isNumber)
            {
                sum = sum + number;   
            }
        }
         Console.WriteLine("The sum of all numbers is: " + sum);
    }
}