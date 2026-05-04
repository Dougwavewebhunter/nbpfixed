import { useEffect, useMemo, useState } from "react";
import { supabase } from "@/lib/supabaseClient";

export default function Browse() {
  const [cats, setCats] = useState<any[]>([]);
  const [subs, setSubs] = useState<any[]>([]);
  const [cat, setCat] = useState<string>("");

  useEffect(() => {
    supabase
      .from("categories")
      .select("*")
      .order("name")
      .then(({ data }) => {
        setCats(data || []);
      });
  }, []);

  useEffect(() => {
    supabase
      .from("subcategories")
      .select("*")
      .order("name")
      .then(({ data }) => {
        setSubs(data || []);
      });
  }, []);

  const activeCat = useMemo(
    () => cats.find((x) => x.slug === cat),
    [cats, cat]
  );

  return (
    <div style={{ padding: 20 }}>
      <h1>Browse Services</h1>

      <div style={{ marginBottom: 20 }}>
        {cats.map((c) => (
          <button
            key={c.id}
            onClick={() => setCat(c.slug)}
            style={{ marginRight: 10 }}
          >
            {c.name}
          </button>
        ))}
      </div>

      <div>
        {subs
          .filter((s) => s.category_slug === cat)
          .map((s) => (
            <div key={s.id}>{s.name}</div>
          ))}
      </div>
    </div>
  );
}
