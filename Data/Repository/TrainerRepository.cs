namespace ITC2Wedstrijd.Data
{
    public class TrainerRepository : BaseRepository, ITrainerRepository
    {
        public IEnumerable<Trainer> TrainerOphalen()
        {
            string sql = @"SELECT * FROM Trainer Order by naam, voornaam";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var trainers = db.Query<Trainer>(sql).ToList();
                return trainers;
            }
        }

        public bool ToevoegenTrainer(Trainer trainer)
        {
            string sql = @"INSERT INTO Trainer (voornaam, naam, straat, huisnummer, gemeente, postcode, land, geboortedatum, geslacht)
                  VALUES (@voornaam, @naam, @straat, @huisnummer, @gemeente, @postcode, @land, @geboortedatum, @geslacht)";

            var parameters = new
            {
                voornaam = trainer.Voornaam,
                naam = trainer.Naam,
                straat = trainer.Straat,
                huisnummer = trainer.Huisnummer,
                gemeente = trainer.Gemeente,
                postcode = trainer.Postcode,
                land = trainer.Land,
                geboortedatum = trainer.Geboortedatum,
                geslacht = trainer.Geslacht
            };

            using IDbConnection db = new SqlConnection(ConnectionString);
            var affectedRows = db.Execute(sql, parameters);

            return affectedRows == 1;
        }

        public bool VerwijderenTrainer(int id)
        {
            string sql = @"DELETE FROM TeamTrainer WHERE trainerid = @id;
                            DELETE FROM Trainer WHERE id = @id";

            using IDbConnection db = new SqlConnection(ConnectionString);
            var affectedRows = db.Execute(sql, new { id });

            return affectedRows >= 1;
        }

        public bool WijzigenTrainer(Trainer trainer)
        {
            string sql = @"UPDATE Trainer
                        SET voornaam = @voornaam,
                            naam = @naam,
                            straat = @straat,
                            huisnummer = @huisnummer,
                            gemeente = @gemeente,
                            postcode = @postcode,
                            land = @land,
                            geboortedatum = @geboortedatum,
                            geslacht = @geslacht
                        WHERE id = @trainerid";

            var parameters = new
            {
                trainerid = trainer.Id,
                voornaam = trainer.Voornaam,
                naam = trainer.Naam,
                straat = trainer.Straat,
                huisnummer = trainer.Huisnummer,
                gemeente = trainer.Gemeente,
                postcode = trainer.Postcode,
                land = trainer.Land,
                geboortedatum = trainer.Geboortedatum,
                geslacht = trainer.Geslacht
            };

            using IDbConnection db = new SqlConnection(ConnectionString);
            var affectedRows = db.Execute(sql, parameters);

            return affectedRows == 1;
        }
    }
} 