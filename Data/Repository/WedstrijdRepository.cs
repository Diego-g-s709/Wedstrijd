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
    }
}