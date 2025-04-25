namespace ITC2Wedstrijd.Data
{
    public class WedstrijdRepository : BaseRepository, IWedstrijdRepository
    {
        public IEnumerable<Wedstrijd> WedstrijdenOphalen()
        {
            string sqlWedstrijden = @"SELECT * FROM Wedstrijd ORDER BY datum DESC";
            string sqlPloegen = @"SELECT P.*, C.*, CL.*, S.*
                                 FROM Ploeg P
                                 INNER JOIN Categorie C ON P.categorieid = C.id
                                 INNER JOIN Club CL ON P.clubid = CL.id
                                 INNER JOIN Sport S ON P.sportid = S.id";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                // Haal eerst alle ploegen op
                var ploegen = db.Query<Ploeg, Categorie, Club, Sport, Ploeg>(
                    sqlPloegen,
                    (ploeg, categorie, club, sport) =>
                    {
                        ploeg.Categorie = categorie;
                        ploeg.Club = club;
                        ploeg.Sport = sport;
                        return ploeg;
                    },
                    splitOn: "Id"
                ).ToList();

                System.Diagnostics.Debug.WriteLine($"Aantal ploegen geladen: {ploegen.Count}");

                // Haal vervolgens alle wedstrijden op
                var wedstrijden = db.Query<Wedstrijd>(sqlWedstrijden).ToList();

                System.Diagnostics.Debug.WriteLine($"Aantal wedstrijden geladen in repository: {wedstrijden.Count}");

                // Koppel de ploegen aan de wedstrijden
                foreach (var wedstrijd in wedstrijden)
                {
                    wedstrijd.Ploeg1 = ploegen.FirstOrDefault(p => p.Id == wedstrijd.PloegId1);
                    wedstrijd.Ploeg2 = ploegen.FirstOrDefault(p => p.Id == wedstrijd.PloegId2);
                }

                return wedstrijden;
            }
        }

        public bool ToevoegenWedstrijd(Wedstrijd wedstrijd)
        {
            string sql = @"INSERT INTO Wedstrijd (datum, ploeg1id, ploeg2id, uitslagploeg1, uitslagploeg2)
                           VALUES (@datum, @ploeg1id, @ploeg2id, @uitslagploeg1, @uitslagploeg2)";

            var parameters = new
            {
                datum = wedstrijd.Datum,
                ploeg1id = wedstrijd.PloegId1,
                ploeg2id = wedstrijd.PloegId2,
                uitslagploeg1 = wedstrijd.UitslagPloeg1,
                uitslagploeg2 = wedstrijd.UitslagPloeg2
            };

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var affectedRows = db.Execute(sql, parameters);
                return affectedRows == 1;
            }
        }

        public bool WijzigenWedstrijd(Wedstrijd wedstrijd)
        {
            string sql = @"UPDATE Wedstrijd
                           SET datum = @datum,
                               ploeg1id = @ploeg1id,
                               ploeg2id = @ploeg2id,
                               uitslagploeg1 = @uitslagploeg1,
                               uitslagploeg2 = @uitslagploeg2
                           WHERE id = @id";

            var parameters = new
            {
                id = wedstrijd.Id,
                datum = wedstrijd.Datum,
                ploeg1id = wedstrijd.PloegId1,
                ploeg2id = wedstrijd.PloegId2,
                uitslagploeg1 = wedstrijd.UitslagPloeg1,
                uitslagploeg2 = wedstrijd.UitslagPloeg2
            };

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var affectedRows = db.Execute(sql, parameters);
                return affectedRows == 1;
            }
        }

        public bool VerwijderenWedstrijd(int id)
        {
            string sql = @"DELETE FROM Wedstrijd WHERE id = @id";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var affectedRows = db.Execute(sql, new { id });
                return affectedRows == 1;
            }
        }
    }
}