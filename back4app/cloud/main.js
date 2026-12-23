Parse.Cloud.define("publishedCourses", async (request) => {
  const query = new Parse.Query("Course");
  query.equalTo("published", true);
  query.ascending("title");
  query.limit(100);
  const rows = await query.find({ useMasterKey: false });
  return rows.map(row => ({
    objectId: row.id,
    title: row.get("title"),
    price: row.get("price")
  }));
});
