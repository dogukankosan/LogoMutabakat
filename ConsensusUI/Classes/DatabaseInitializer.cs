using System;
using System.Data.SQLite;
using System.IO;
using System.Reflection;
using System.Windows.Forms;

namespace ConsensusUI.Classes
{
    // Creates the local settings database on first run when it does not exist.
    internal static class DatabaseInitializer
    {
        private const string SchemaResource = "ConsensusUI.Database.sqlite_schema.sql";

        // Default users; change them from "Kullanıcı Ayarları" after first login.
        private const string DefaultAdminUser = "admin";
        private const string DefaultAdminPassword = "admin";
        private const string DefaultUser = "kullanici";
        private const string DefaultUserPassword = "1234";

        internal static void EnsureCreated()
        {
            string dbDirectory = Path.Combine(Application.StartupPath, "Database");
            string dbPath = Path.Combine(dbDirectory, "Settings.db");
            if (File.Exists(dbPath))
                return;

            try
            {
                Directory.CreateDirectory(dbDirectory);
                SQLiteConnection.CreateFile(dbPath);
                using (var connection = new SQLiteConnection(SQLiteCrud.connectionString))
                {
                    connection.Open();
                    using (var transaction = connection.BeginTransaction())
                    {
                        using (var command = new SQLiteCommand(ReadSchema(), connection, transaction))
                            command.ExecuteNonQuery();

                        InsertUser(connection, transaction, DefaultAdminUser, DefaultAdminPassword);
                        InsertUser(connection, transaction, DefaultUser, DefaultUserPassword);
                        transaction.Commit();
                    }
                }
            }
            catch (Exception ex)
            {
                TextLog.TextLogging("Settings.db oluşturulamadı: " + ex.Message + " --- " + ex, "1");
                if (File.Exists(dbPath))
                    File.Delete(dbPath);
                throw;
            }
        }

        private static void InsertUser(SQLiteConnection connection, SQLiteTransaction transaction, string userName, string password)
        {
            using (var command = new SQLiteCommand("INSERT INTO AdminLogin (UserName, UserPassword) VALUES (@u, @p)", connection, transaction))
            {
                command.Parameters.AddWithValue("@u", userName);
                command.Parameters.AddWithValue("@p", EncryptionHelper.Encrypt(password));
                command.ExecuteNonQuery();
            }
        }

        private static string ReadSchema()
        {
            using (Stream stream = Assembly.GetExecutingAssembly().GetManifestResourceStream(SchemaResource))
            {
                if (stream == null)
                    throw new InvalidOperationException("Embedded schema not found: " + SchemaResource);
                using (var reader = new StreamReader(stream))
                    return reader.ReadToEnd();
            }
        }
    }
}
