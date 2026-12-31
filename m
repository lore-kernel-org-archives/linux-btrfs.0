Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=167.104.49.167
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798742647;
	b=BiIIu2ZyOfMkADkT+tuS3NIZfEoF7C+OEBE8wj4+WrNNXb2TxMuf3qTlIShDorQ19xqX
	 m3o4E8iam2kOeWDjilZjhjzdR7eCDGOvqVROC6xhVPEyNOfQUKt6yrGnft4lVo0KN9T1B
	 X2Iw97iPqmlNOzY8fde+sQp/JvcCngaoPdlIT1v5ncEqhyXWvsdwtYjHR9tFL0AdfaMcV
	 FxP5Oh4L0QehgLtHReakhPFW6JbAtieUqis3Uw2xjTBWhhAmFLoJLtKLdnEJMixjZ6sNc
	 H9o804sxHNiYAyvJ0BDj7VO0uXqj24tiXhiRWaIV9OGDmUxzSkbZUX0N0kQOkgSgykg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798742647;
	h=DMARC-Filter:DKIM-Signature:DKIM-Signature:Feedback-ID:
	 X-Pm-Original-To:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-MIME-Autoconverted:Content-Type;
	bh=okWzniKcea269N530vKAlCOyy54wEgXcF55nZZgQNfw=;
	b=Sn1JEB09h6Bz3nWS/T7imR3RZSYEL3kyB7vMwbuHB8mcRfV+lrP2mWQ5o1TXpTcxkpyJ
	 hCQE1g62xJhssqdlcR5Hjx6VQ1t+MszPSTWidKGgqkaLuH2XmMoxyU2wCmWDf2GSd0Yhc
	 dUXQ/YZzIw+ShYYf1+ZuVyNvdVgDLYhz/BVldGu5Q5ZlwikT3hJqd+qAuufGl8wj3jEcH
	 tTqcc5VrctdfzytVKAljzoNu2Ts7lV2u8McNTVWjlCPpI+kDV0PRlNc8BdtO35Ns9GrqU
	 vgoYK5I5beeurjbqwjLZSoruZAx4eDARpgpA1D1CqAiRGuXkjIZ/rnLJ+enQ1DVjChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flaviutamas.com;
	spf=pass smtp.mailfrom=flaviutamas.com;
	dkim=pass header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=rsRzXryO;
	dkim=pass header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b="vZj+aRo/";
	arc=none smtp.remote-ip=167.104.49.167
Received: from sendmail-50.purelymail.com (sendmail-50.purelymail.com [167.104.49.167])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12DEF606A31F
	for <linux-btrfs@vger.kernel.org>; Thu, 31 Dec 2026 18:44:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 12DEF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flaviutamas.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flaviutamas.com header.i=@flaviutamas.com header.a=rsa-sha256 header.s=purelymail2 header.b=rsRzXryO;
	dkim=pass (2048-bit key, unprotected) header.d=purelymail.com header.i=@purelymail.com header.a=rsa-sha256 header.s=purelymail2 header.b=vZj+aRo/
DKIM-Signature: a=rsa-sha256; b=rsRzXryOLSB0rkOR3JRqvPpJM43fYOgveE25ZEZfOhm0IYX0QeNkYBGPYy1qQzfc9Q3y88RVEtGGok3GyXoA/VF04E38u96y1S+2LmypaVuMrXIxuh0ftkAq8X8jDBTT2YlwdBnKTyVlJBfbQJ/S+Ft9xApS2Cb7JE7HQsbHyetmXWGARPwNMGHXbH8jpK1AjIqlkY8rvCOcRkoVHjgmqrQd5JEyIG6Sjhe4LgK0Vw2IrlsndHy/6LuOAixFN2sVFUzBSv6N+I2Pmk+mjWzt/sGoUZGAORg4tfy6eN+5BNfhWxfV7jAIjOooJkiTpWEW4eVBFLzUBF8uGpsaDubUwg==; s=purelymail2; c=relaxed/simple; d=flaviutamas.com; v=1; bh=5RBwgfh8NYBXoXIWGQKPpbqnIzTzgfR1RD5+Ai691FE=; h=Received:From:To:Subject:Date:Message-ID;
DKIM-Signature: a=rsa-sha256; b=vZj+aRo/mukmSQEuXqI7o8SWNnBT0uHOp0e2V/xzSjjaCg6luYQ2poTsnswTIu3gDLLAAxIPPGbsRYL05ANQgFtkBXhQVYLh99do3kUHNTO3szvDXVX2ikv9of8VQvBUDMVnZZPekEaaOGg8afEYgIhHSV1HR1nZv+6Mwo+wsp8+52rU7FGjw3RF0dB9+rE8kHixcGK53iotMZYjTh6xDPRT5ntIxgfg0O/HmQ5czvOTKoRrWySdEXQvfPxL+Pk28MBOgAOjIFJ6NHU5tcEgXq32Nk70tKKTQdVmYLAkRKMXQO32Lf9Nqc3XfsPz95vhD/TQ+y5h0bKLd4mWEgUeXw==; s=purelymail2; c=relaxed/simple; d=purelymail.com; v=1; bh=5RBwgfh8NYBXoXIWGQKPpbqnIzTzgfR1RD5+Ai691FE=; h=Feedback-ID:Received:From:To:Subject:Date:Message-ID;
Feedback-ID: 10499:2367:null:purelymail
X-Pm-Original-To: linux-btrfs@vger.kernel.org
Authentication-Results: purelymail.com; auth=pass
Received: by smtp.purelymail.com (Purelymail SMTP) with ESMTPSA id 2022306166;
          (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
          Thu, 31 Dec 2026 18:43:48 +0000 (UTC)
From: Flaviu Tamas <me@flaviutamas.com>
To: David Sterba <dsterba@suse.com>
Cc: Flaviu Tamas <me@flaviutamas.com>,
	Chris Mason <mason@kernel.org>,
	linux-btrfs@vger.kernel.org
Subject: [PATCH 1/4] btrfs: use rb_find() in is_shared_data_backref()
Date: Thu, 31 Dec 2026 13:42:50 -0500
Message-ID: <20261231184320.404973-2-me@flaviutamas.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261231184320.404973-1-me@flaviutamas.com>
References: <20261231184320.404973-1-me@flaviutamas.com>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-MIME-Autoconverted: from 8bit to quoted-printable by Purelymail
Content-Type: text/plain; charset=UTF-8

Replace the open-coded rbtree lookup loop in is_shared_data_backref()
with rb_find() using a prelim_ref_find_cmp() comparator matching the
descending order of prelim_ref_rb_add_cmp(). Switch the return type to
bool and mark the preftrees parameter const.

No functional change.

Assisted-by: Gemini Neon, OpenAI GPT-6.3 Astra
Signed-off-by: Flaviu Tamas <me@flaviutamas.com>
---
 fs/btrfs/backref.c | 31 +++++++++++--------------------
 1 file changed, 11 insertions(+), 20 deletions(-)

diff --git a/fs/btrfs/backref.c b/fs/btrfs/backref.c
index 4ab79bd7c5ca..feccfb413630 100644
--- a/fs/btrfs/backref.c
+++ b/fs/btrfs/backref.c
@@ -439,29 +439,20 @@ static int add_indirect_ref(const struct btrfs_fs_inf=
o *fs_info,
 =09=09=09      wanted_disk_byte, count, sc, gfp_mask);
 }
=20
-static int is_shared_data_backref(struct preftrees *preftrees, u64 bytenr)
+static int prelim_ref_find_cmp(const void *key, const struct rb_node *node=
)
 {
-=09struct rb_node **p =3D &preftrees->direct.root.rb_root.rb_node;
-=09struct rb_node *parent =3D NULL;
-=09struct prelim_ref *ref =3D NULL;
-=09struct prelim_ref target =3D {};
-=09int result;
-
-=09target.parent =3D bytenr;
+=09/*
+=09 * Matches prelim_ref_rb_add_cmp(), which passes the existing node
+=09 * first to prelim_ref_compare() (storing the tree in descending order)=
.
+=09 */
+=09return prelim_ref_compare(rb_entry(node, struct prelim_ref, rbnode), ke=
y);
+}
=20
-=09while (*p) {
-=09=09parent =3D *p;
-=09=09ref =3D rb_entry(parent, struct prelim_ref, rbnode);
-=09=09result =3D prelim_ref_compare(ref, &target);
+static bool is_shared_data_backref(const struct preftrees *preftrees, u64 =
bytenr)
+{
+=09const struct prelim_ref target =3D { .parent =3D bytenr };
=20
-=09=09if (result < 0)
-=09=09=09p =3D &(*p)->rb_left;
-=09=09else if (result > 0)
-=09=09=09p =3D &(*p)->rb_right;
-=09=09else
-=09=09=09return 1;
-=09}
-=09return 0;
+=09return rb_find(&target, &preftrees->direct.root.rb_root, prelim_ref_fin=
d_cmp);
 }
=20
 static int add_all_parents(struct btrfs_backref_walk_ctx *ctx,
--=20
2.56.1

