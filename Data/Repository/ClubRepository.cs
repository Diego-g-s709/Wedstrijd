namespace ITC2Wedstrijd.Data
{
    public class ClubRepository : BaseRepository, IClubRepository
    {
        public IEnumerable<ClubMetPloeg> ClubMetPloegOphalen()
        {
            string sql = @"SELECT c.Id, c.Naam, p.Id, p.Naam, p.ClubId
                   FROM Club c
                   JOIN Ploeg p ON p.ClubId = c.Id";

            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var clubDict = new Dictionary<int, ClubMetPloeg>();

                var result = db.Query<Club, Ploeg, ClubMetPloeg>(
                    sql,
                    (club, ploeg) =>
                    {
                        if (!clubDict.TryGetValue(club.Id, out var clubMetPloegen))
                        {
                            clubMetPloegen = new ClubMetPloeg
                            {
                                ClubNaam = club.Naam,
                                Ploegen = new List<Ploeg>()
                            };
                            clubDict.Add(club.Id, clubMetPloegen);
                        }

                        clubMetPloegen.Ploegen.Add(ploeg);
                        return clubMetPloegen;
                    },
                    splitOn: "Id" // geeft aan waar Dapper moet splitsen tussen Club en Ploeg object
                );

                return clubDict.Values;
            }
        }

        public IEnumerable<Club> ClubOphalen()
        {
            string sql = @"SELECT * FROM Club Order By naam";
            using (IDbConnection db = new SqlConnection(ConnectionString))
            {
                var Club = db.Query<Club>(sql).ToList();
                return Club;
            }
        }

        public bool ToevoegenClub(Club club)
        {
            string sql = @"INSERT INTO Club (naam) VALUES ('" + club.Naam + "')";

            using IDbConnection db = new SqlConnection(ConnectionString);
            var affectedRows = db.Execute(sql);

            return affectedRows == 1;
        }

        public bool VerwijderenClub(int id)
        {
            string sql = @"DELETE FROM Club WHERE id = @id";

            using IDbConnection db = new SqlConnection(ConnectionString);
            var affectedRows = db.Execute(sql, new { id });

            return affectedRows == 1;
        }

        public bool WijzigenClub(Club club)
        {
            string sql = @"UPDATE Club
                              SET naam = '" + club.Naam + "' WHERE id = " + @club.Id;

            using IDbConnection db = new SqlConnection(ConnectionString);
            var affectedRows = db.Execute(sql);

            return affectedRows == 1;
        }
    }
}