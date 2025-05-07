namespace ITC2Wedstrijd.Data
{
    public class TeamTrainerRepository : BaseRepository, ITeamTrainerRepository
    {
        public IEnumerable<Trainer> BeschikbareTrainerOphalen(Ploeg ploeg)
        {
            string sql = @"SELECT *
                    FROM Trainer
                    WHERE id NOT IN (SELECT trainerid FROM TeamTrainer TT WHERE TT.ploegid = @ploegid)
                    Order by naam, voornaam";

            var parameters = new { ploegid = ploeg.Id };

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var trainers = db.Query<Trainer>(sql, parameters);
                return trainers;
            }
        }

        public IEnumerable<Trainer> TrainerInPloegOphalen(Ploeg ploeg)
        {
            string sql = @"SELECT T.*
                    FROM Trainer T
                    INNER JOIN TeamTrainer TT ON T.id = TT.trainerid
                    WHERE TT.ploegid = @ploegid
                    Order by T.naam, T.voornaam";

            var parameters = new { ploegid = ploeg.Id };

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var trainers = db.Query<Trainer>(sql, parameters);
                return trainers;
            }
        }

        public bool TrainerInPloegPlaatsen(Trainer trainer, Ploeg ploeg)
        {
            string sql = @"INSERT INTO TeamTrainer (trainerid, ploegid)
                  VALUES (@trainerid, @ploegid)";

            var parameters = new { trainerid = trainer.Id, ploegid = ploeg.Id };

            using IDbConnection db = new SqlConnection(ConnectionString);
            var affectedRows = db.Execute(sql, parameters);

            return affectedRows == 1;
        }

        public bool TrainerUitPloegHalen(Trainer trainer, Ploeg ploeg)
        {
            string sql = @"DELETE FROM TeamTrainer WHERE trainerid=@trainerid
                           AND ploegid=@ploegid";

            using IDbConnection db = new SqlConnection(ConnectionString);
            var affectedRows = db.Execute(sql, new { trainerid=trainer.Id, ploegid=ploeg.Id });

            return affectedRows == 1;
        }
    }
} 