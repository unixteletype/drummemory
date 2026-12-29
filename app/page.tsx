import type { Metadata } from "next";
export const metadata: Metadata = {
  title: "drummemory.com",
  metadataBase: new URL("https://www.drummemory.com/"),
  alternates: { canonical: "/" },
};

export default function Home() {
  return (
    <main>
      <h1>drummemory.com</h1>
      <p>Something new is coming soon.</p>
    </main>
  );
}
