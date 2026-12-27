import './globals.css';
export const metadata = {
  title: 'drummemory.com',
  metadataBase: new URL('https://www.drummemory.com/'),
  alternates: { canonical: '/' },
};
export default function RootLayout({ children }) {
  return <html lang="en"><body>{children}</body></html>;
}
