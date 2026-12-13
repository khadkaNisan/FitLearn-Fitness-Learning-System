using System;
using System.Security.Cryptography;

namespace FitLearn.Helpers
{
    /// <summary>Single authority for password hashing (PBKDF2-SHA1, 10k iterations).</summary>
    public static class PasswordHelper
    {
        private const int Iterations = 10000;
        private const int SaltSize = 16;
        private const int HashSize = 32;

        public static string CreateHash(string password)
        {
            if (string.IsNullOrEmpty(password)) throw new ArgumentException("Password required.");
            byte[] salt = new byte[SaltSize];
            using (var rng = new RNGCryptoServiceProvider()) rng.GetBytes(salt);
            byte[] hash = Derive(password, salt);
            return Iterations + "." + Convert.ToBase64String(salt) + "." + Convert.ToBase64String(hash);
        }

        public static bool Verify(string password, string stored)
        {
            try
            {
                if (string.IsNullOrEmpty(password) || string.IsNullOrEmpty(stored)) return false;
                string[] parts = stored.Split('.');
                if (parts.Length != 3) return false;
                int iters = int.Parse(parts[0]);
                byte[] salt = Convert.FromBase64String(parts[1]);
                byte[] expected = Convert.FromBase64String(parts[2]);
                byte[] actual;
                using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, iters)) actual = pbkdf2.GetBytes(expected.Length);
                return SlowEquals(expected, actual);
            }
            catch { return false; }
        }

        private static byte[] Derive(string password, byte[] salt)
        {
            using (var pbkdf2 = new Rfc2898DeriveBytes(password, salt, Iterations)) return pbkdf2.GetBytes(HashSize);
        }

        private static bool SlowEquals(byte[] a, byte[] b)
        {
            if (a == null || b == null || a.Length != b.Length) return false;
            int diff = 0;
            for (int i = 0; i < a.Length; i++) diff |= a[i] ^ b[i];
            return diff == 0;
        }
    }
}
