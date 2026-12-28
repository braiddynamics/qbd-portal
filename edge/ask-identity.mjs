// Shared by the local preview and the Worker. Never forward Cookie or trust a visitor header.
const uuid = /^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$/i;
export function askIdentity(incoming, secure = true) {
  const path = 'Path=/api/v1/ask; HttpOnly; SameSite=Strict' + (secure ? '; Secure' : '');
  const cookies = (incoming.get('cookie') || '').split(';').map(v=>v.trim()).filter(v=>v.startsWith('qbd_visitor='));
  const current = cookies.length === 1 ? cookies[0].slice('qbd_visitor='.length) : '';
  const conversation = incoming.get('X-QBD-Conversation-Id');
  if (incoming.get('X-QBD-Analytics') === 'off' || !uuid.test(conversation)) {
    return {headers:{'X-QBD-Analytics':'off'}, cookie:cookies.length ? 'qbd_visitor=; Max-Age=0; '+path : null};
  }
  const visitor = uuid.test(current) ? current : crypto.randomUUID();
  return {
    headers:{'X-QBD-Visitor-Id':visitor,'X-QBD-Conversation-Id':conversation},
    cookie:'qbd_visitor='+visitor+'; Max-Age=31536000; '+path
  };
}
