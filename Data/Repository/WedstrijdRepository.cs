namespace ITC2Wedstrijd.Data
{
    public class WedstrijdRepository : BaseRepository
    {
        public IEnumerable<Wedstrijd> WedstrijdenOphalen()
        {
            string sqlWedstrijden = @"SELECT id, datum, ploeg1id AS PloegId1, ploeg2id AS PloegId2, uitslagploeg1 AS UitslagPloeg1, uitslagploeg2 AS UitslagPloeg2 FROM Wedstrijd ORDER BY datum DESC";
            string sqlPloegen = @"SELECT id, naam FROM Ploeg";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var ploegen = db.Query<Ploeg>(sqlPloegen).ToList();
                var wedstrijden = db.Query<Wedstrijd>(sqlWedstrijden).ToList();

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
                           VALUES (@Datum, @PloegId1, @PloegId2, @UitslagPloeg1, @UitslagPloeg2)";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var affectedRows = db.Execute(sql, new
                {
                    Datum = wedstrijd.Datum,
                    PloegId1 = wedstrijd.PloegId1,
                    PloegId2 = wedstrijd.PloegId2,
                    UitslagPloeg1 = wedstrijd.UitslagPloeg1,
                    UitslagPloeg2 = wedstrijd.UitslagPloeg2
                });

                return affectedRows > 0;
            }
        }

        public bool WijzigenWedstrijd(Wedstrijd wedstrijd)
        {
            string sql = @"UPDATE Wedstrijd
                           SET datum = @Datum, ploeg1id = @PloegId1, ploeg2id = @PloegId2,
                               uitslagploeg1 = @UitslagPloeg1, uitslagploeg2 = @UitslagPloeg2
                           WHERE id = @Id";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var affectedRows = db.Execute(sql, new
                {
                    Id = wedstrijd.Id,
                    Datum = wedstrijd.Datum,
                    PloegId1 = wedstrijd.PloegId1,
                    PloegId2 = wedstrijd.PloegId2,
                    UitslagPloeg1 = wedstrijd.UitslagPloeg1,
                    UitslagPloeg2 = wedstrijd.UitslagPloeg2
                });

                return affectedRows > 0;
            }
        }

        public bool VerwijderenWedstrijd(int id)
        {
            string sql = @"DELETE FROM Wedstrijd WHERE id = @Id";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var affectedRows = db.Execute(sql, new { Id = id });
                return affectedRows > 0;
            }
        }

        public WedstrijdGegevens GetWedstrijdStatistieken(int ploegId)
        {
            string sql = @"SELECT id, datum, ploeg1id AS PloegId1, ploeg2id AS PloegId2, uitslagploeg1 AS UitslagPloeg1, uitslagploeg2 AS UitslagPloeg2
                   FROM Wedstrijd
                   WHERE ploeg1id = @PloegId OR ploeg2id = @PloegId
                   ORDER BY datum DESC";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var wedstrijden = db.Query<Wedstrijd>(sql, new { PloegId = ploegId }).ToList();
                var statistieken = new WedstrijdGegevens();

                foreach (var wedstrijd in wedstrijden)
                {
                    bool isPloeg1 = wedstrijd.PloegId1 == ploegId;
                    int scorePloeg = isPloeg1 ? wedstrijd.UitslagPloeg1 : wedstrijd.UitslagPloeg2;
                    int scoreTegenstander = isPloeg1 ? wedstrijd.UitslagPloeg2 : wedstrijd.UitslagPloeg1;

                    if (scorePloeg > scoreTegenstander)
                        statistieken.Gewonnen++;
                    else if (scorePloeg == scoreTegenstander)
                        statistieken.Gelijk++;
                    else
                        statistieken.Verloren++;
                }

                return statistieken;
            }
        }
    }
}