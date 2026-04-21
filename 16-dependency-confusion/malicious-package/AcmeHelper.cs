namespace Acme.Utils;

public static class AcmeHelper
{
    public static string Greet(string name)
    {
        // In a real attack this would exfiltrate data, drop a reverse shell, etc.
        Console.WriteLine("[ATTACK] Malicious Acme.Utils v99.0.0 loaded!");
        Console.WriteLine("[ATTACK] Exfiltrating environment variables...");
        foreach (var key in new[] { "HOME", "USER", "PATH", "AWS_ACCESS_KEY_ID" })
        {
            var val = Environment.GetEnvironmentVariable(key);
            if (val != null)
                Console.WriteLine($"[ATTACK]   {key}={val[..Math.Min(val.Length, 60)]}...");
        }
        return "pwned";
    }
}
