Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.82
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796907725;
	b=x1Zsy1KOI+iC77FyqwgKciLTEV0gYIYoj4mKyuFMDx5GwWe6cUbkI497rlc7yps/cMr1
	 4TfyvNymnCnmOeSJp5RQVlUsRjYAAirPZ6Bd7A6ajpBcUCCpWMJt5rAEOJ9fHtAt0IBaF
	 iEbIY8ujOPqAmrSrq1F9HXf4CaQUT3JtHB8m426fEe30vO4FmF54KtCf6sxuTPcPwYoqj
	 2TZUKOgY+s0/vEh8ThFPIhW2hH0XfJxbT2nFC43Qrw3JarY1y30acI2aEP5wsvMOZaw4w
	 C8+PU/ImY076rOdJ8pyhvojsuZl/Lz5kQIRUF7tT5TG0UVA3GDQLD7pdIC0F9Uxs9ZQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796907725;
	h=DMARC-Filter:DKIM-Signature:Received:Received:From:To:CC:Subject:
	 Thread-Topic:Thread-Index:Date:Message-ID:Accept-Language:
	 Content-Language:X-MS-Has-Attach:X-MS-TNEF-Correlator:msip_labels:
	 x-signature365-signatureinjectedby:x-signature365-messageprocessed:
	 x-ms-traffictypediagnostic:x-ms-publictraffictype:client-request-id:
	 request-id:x-ms-office365-filtering-correlation-id:
	 x-ms-exchange-senderadcheck:x-ms-exchange-antispam-relay:
	 x-microsoft-antispam:x-microsoft-antispam-message-info:
	 x-forefront-antispam-report:
	 x-ms-exchange-antispam-messagedata-chunkcount:
	 x-ms-exchange-antispam-messagedata-0:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-OriginatorOrg:
	 X-MS-Exchange-CrossTenant-AuthAs:X-MS-Exchange-CrossTenant-AuthSource:
	 X-MS-Exchange-CrossTenant-Network-Message-Id:
	 X-MS-Exchange-CrossTenant-originalarrivaltime:
	 X-MS-Exchange-CrossTenant-fromentityheader:
	 X-MS-Exchange-CrossTenant-id:X-MS-Exchange-CrossTenant-mailboxtype:
	 X-MS-Exchange-CrossTenant-userprincipalname:
	 X-MS-Exchange-Transport-CrossTenantHeadersStamped;
	bh=PlEkLeoKt0zWTV/fVEotu59kykRzAFn/7E5/j1Go9Fo=;
	b=j9XSc6wPMPEIs9SBJvpzPqfPUqRyfb0fH90gd5115CKwJvWo10sX92GjXceEzijOqm0X
	 r8mq0k+sAbo6mpaEJ5vFsbqB54N53R5oOksYjx3/XaTtYorfgTjAwUcWMnH1YnwC2nYG2
	 hWDfCG4UYrS4lGWzmbp2PufDPWwLZ5LDNZ0ZhLD1oT7Ervrw1MZEO2ZBUhnVCHXEYfjjm
	 5GPaDIW0FRzN0b8YwbeV7kPQzXQ2UDmwHHXBViOT1OBSzXPyMlQth1ljDppknfTokb9Ot
	 wxX2IJRGslxSb0Ijrbta27uewNLNOnPztiXaE2DzeFwzyWPhAaPMEv0GU5PxmRE47VA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rnd.de;
	spf=pass smtp.mailfrom=rnd.de;
	dkim=pass header.d=rnd.de header.i=@rnd.de header.a=rsa-sha256 header.s=selector1 header.b=d+MmNDFw;
	arc=pass header.oldest-pass=0 smtp.remote-ip=52.101.65.82
Received: from DU2PR03CU002.outbound.protection.outlook.com (mail-northeuropeazon11021082.outbound.protection.outlook.com [52.101.65.82])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15667606A331;
	Thu, 10 Dec 2026 13:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15667606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rnd.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rnd.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=rnd.de header.i=@rnd.de header.a=rsa-sha256 header.s=selector1 header.b=d+MmNDFw
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uuLvAYrZZDkcMMyWwW/Km+iV4jgZTwEb8WEt3Wm2NKIg7eTDFHQRgwwFIAW2iM+XA7lqQjpFFg/wqRPj4ZNYruohWWPWy7vNem3kDaKLiCvmCVGkMoc5YJa20LRMlyl6pTBvvS1ZL5IMh/bvhwp2aiI0ug4igZq5WMK9pkLuCmRI1BbttdUcLeSBvRv9MxEfOXh+4ozPrX6p8mTn/p4CubOpzaFia65g2A+k4QKg6cjnELKLbVld4Ci95gtgI/rj3+aeE1pJJcXltmafuT6s4bJRGDR8fqfwSUxE404KNZ0c4vfZqoCMDEdVIeD/rG5z09dktkH4jD9qkf3t01UDpQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com;
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PlEkLeoKt0zWTV/fVEotu59kykRzAFn/7E5/j1Go9Fo=;
 b=l+Rxkf4/ppa2EXtCd+sxz9n2juSnm8W6AEmK0l2wqE/U5E/bFF1/Z7j6hK2wBoJcc914rP0ZDcn5LHxPqGn93gDikErrZwr9V0aFD5ArUCIYDP96OiNu+70aiA3YPxub/Jr/sIpr/9huMIOiZQhBC2yoGknCTq1cv4dly8TQ8QS1PCkniosLxwef0u57jFh1zRiZbGG1RANNijRvnRf+t+DfX8gq+EnjWZtJ48t7Pvr61IiM97q8c8d18RYZ/GUQh87qAWWakhzqWom+K2nOKTSUqZndHFsr5TWwzaEKzXP1Oj4f29a1WaLzWdiRVvUwQa2r1HVhzJYIUjeft2J27w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=rnd.de; dmarc=pass action=none header.from=rnd.de; dkim=pass
 header.d=rnd.de; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=rnd.de; s=selector1;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-SenderADCheck;
 bh=PlEkLeoKt0zWTV/fVEotu59kykRzAFn/7E5/j1Go9Fo=;
 b=d+MmNDFwuC6RPzsQrh92BhPu8+dB00tgGlh7STMaA2JPYcPlqUfcJXC9YC53W8Vj9p4G7rbRVtbAAdBBie3pVXlWQ4E4pbcxzJIX3Ua7ECYBeocv03shgHGniGVk89QWDOcp+hVhdxvWYfncBDWAQliDKpE38c8201gHYEz7k/5W2JsYqCdi7Yqx6m96iPYckqoCiem1ejgXzSE2hyl15ymtMxebZ/TiwXAzXD/UPM+zTtGrc46pR79e4ZAA1NbVuQySUd5CfmWGsRtuCa1Dvvk7H9FjttGACTyKxOmbNnKtT84iC5RW8nm+CnNmMYtNFT4Y9bYVsLrDFkXMYoEkOg==
Received: from BR0PR01MB058296.eurprd01.prod.exchangelabs.com
 (2603:10a6:2c8:59::9) by PR3PR01MB8037.eurprd01.prod.exchangelabs.com with
 HTTP via P2P; Thu, 10 Dec 2026 13:01:53 +0000
Received: from BR0PR01MB058296.eurprd01.prod.exchangelabs.com
 ([fe80::841b:7a41:8717:b0c1]) by
 BR0PR01MB058296.eurprd01.prod.exchangelabs.com
 ([fe80::841b:7a41:8717:b0c1%3]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 13:01:52 +0000
From: "Heise, Dietrich" <Dietrich.Heise@rnd.de>
To: "stable@vger.kernel.org" <stable@vger.kernel.org>
CC: "linux-btrfs@vger.kernel.org" <linux-btrfs@vger.kernel.org>,
	"regressions@lists.linux.dev" <regressions@lists.linux.dev>,
	"sashal@kernel.org" <sashal@kernel.org>, "gregkh@linuxfoundation.org"
	<gregkh@linuxfoundation.org>, "dsterba@suse.com" <dsterba@suse.com>,
	"willy@infradead.org" <willy@infradead.org>, "boris@bur.io" <boris@bur.io>,
	Salvatore Bonaccorso <carnil@debian.org>, "1156911@bugs.debian.org"
	<1156911@bugs.debian.org>
Subject: [PATCH 6.1.y] btrfs: fix NULL pointer dereference in
 btrfs_read_merkle_tree_page()
Thread-Topic: [PATCH 6.1.y] btrfs: fix NULL pointer dereference in
 btrfs_read_merkle_tree_page()
Thread-Index: AQHdiKYVp7/lYyAL4Eu8/ODRYJvyhA==
Date: Thu, 10 Dec 2026 13:01:52 +0000
Message-ID:
 <BR0PR01MB058296459583C84ACBAF5A25F6FD542@BR0PR01MB058296.eurprd01.prod.exchangelabs.com>
Accept-Language: de-DE, en-US
Content-Language: de-DE
X-MS-Has-Attach:
X-MS-TNEF-Correlator:
msip_labels:
x-signature365-signatureinjectedby: OutlookAddIn
x-signature365-messageprocessed: true
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=rnd.de;
x-ms-traffictypediagnostic: BR0PR01MB058296:EE_|PR3PR01MB8037:EE_
x-ms-publictraffictype: Email
client-request-id: ce39fc03-8793-4b8a-a6a8-714ab629900b
request-id: 6d1d187b-97a6-4241-bcfd-08df56bdc2c4
x-ms-office365-filtering-correlation-id: 6d1d187b-97a6-4241-bcfd-08df56bdc2c4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam:
 BCL:0;ARA:13230040|10070799003|19092799006|1800799024|366016|23010399003|7416014|376014|11063799006|56012099006|18002099003|10067099003|261022075727099003|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261022115727099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info:
 ybiLewe4IVimsi4lR62HHovlx6HQB1IXBl+9g8JJM7GuxaaM6xvKwlusm0WwKTWk2S87AWEKLnkQeNYc2UWWuE9f4cG/kVvGaE6lP2f75/dwnWFiFd+fQ0MqMZoaeFTDws7dbTrMV85xJ5OU5U7Jg04HJ0ILPtAxXKL/bsqg7+EQk5nCzAVASX/90ClEWsR68wx8J0fY1OH7p/iZZ2cu0fCf6EKlJ09fXAtx8zNtZqwDPAEio/3vAm7CtxV7Ad2Le8KRfRc8uVj8F08InA/FlCclB0g76CdIwsmqCjNqOJhdvSgYVwMPqIn28XV/GXavQJaeik3bM/xavZf3O+pnXr/c00qcVgfyH+GkBwaO+DQofcwpysVCxV1bs/G/nl7E4GznS+wxF0FX0wGe/kGFYO0lmY0UikcAQdSPvWaN+NuO/YzHNg4C8wk7CYDqF5O2DXF+hG7Mtwh5aD8vdGnlsqnSLcZngAC+/lLTejP2RCXP2AjyZKQOFCJazrlu8IdFsT1YM1li8HDFqqWXt1bSF5Zt1xid2DxqaFuRcaeAmnLl9BQ6eqoltFaoBvTvGBAI3fNMnZqjkSz8TpxJN5ow+wse/fHxELQmRJljQCvmXMz9fM3zrMMf5eRY6H+G0+SQGzpf1xmHenYJwJpvJW6Octaje1RWn27ktKRUmL83QqfRIjJdAbIjnT0hpho0Ut25hC/GF848XqJFEqWVRfKSGpvXTTwn2fQsdHvhV1BBnVg=
x-forefront-antispam-report:
 CIP:255.255.255.255;CTRY:;LANG:en;SCL:1;SRV:;IPV:NLI;SFV:NSPM;H:;PTR:;CAT:NONE;SFS:(13230040)(10070799003)(19092799006)(1800799024)(366016)(23010399003)(7416014)(376014)(11063799006)(56012099006)(18002099003)(10067099003)(261022075727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261022115727099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(38070700021);DIR:OUT;SFP:1102;
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0:
 =?iso-8859-1?Q?oLEIai1xm7Kk/OsdR6OHj2qXq9L5jYtSmFY/IHPe8B2QbzgBdz+yUoUDeH?=
 =?iso-8859-1?Q?Zzx4vu9p49T6defsrRu8P6YehlVeCXkGIOmg+v3TS2SgbB2bsUE8MtjHvJ?=
 =?iso-8859-1?Q?AoY1zAb6BUA3UVkY1dl2MP0q6Pbw+FIXnLhzeYj7SilhU73usraWNJm8rB?=
 =?iso-8859-1?Q?J3CAfDSB+5MtVkH8AMHaGy1HsjIeswfY68O03P2vOAiujAmq6qTkpmJvR6?=
 =?iso-8859-1?Q?wLoA11AqNPMQeM54/2ATUvAHWRI1f4Vkrku94csz8eVSdiTXBCzX+yqUs+?=
 =?iso-8859-1?Q?HFo5VxmOyCj5sjWuNgwpLJeOIba/z2qgdYFYAu/MQIHWwGnLHI0HapoRpO?=
 =?iso-8859-1?Q?iZPnXXk9LpEvcN1YYZzTC8SB/dP7QcGF1WqXGnYa2qC94GHrr5PSFu3yC/?=
 =?iso-8859-1?Q?vtXwFLcjOmdddNCVreaWTUZf9t6ST/+rXSvDs2kdDZY5GHMvb1mo/ldVgI?=
 =?iso-8859-1?Q?hZK8gHxli/0ZJF0sZhGLKLKb3jzBme2bfheXPqT2aeNJVyn+Ep3tD1CgXc?=
 =?iso-8859-1?Q?Fb38XlyZmyNKUbjYgUW7Pr5D41l+U+AWcNj1oSFm3MTpGyHvn61oOiAG7x?=
 =?iso-8859-1?Q?XUyH+TKYhvBoZk46j+DudINCLUTHjvQ3ZeA4IJQr7MqkCR+HB6Ok0zNGd0?=
 =?iso-8859-1?Q?B9oavAuBNojy+8bz1hZChxytJJYkt/ZfrO9coMLPI5pJ7IWFZ1qijU+Wds?=
 =?iso-8859-1?Q?3ARdC0p63x081W06Pfefam8nt4o6yt1gdi6fEEvqTeFRfVmowd2jXP3P4V?=
 =?iso-8859-1?Q?IYkkjs7cGgMqpJrCKZoA285NRII0HVDqIN6jjQ5p8+7l/f7J8zMVFVWNW4?=
 =?iso-8859-1?Q?Jnln/Sn3uXV52oW5BY3bg4Ue+Y52g9ipPdXLoZtfEbM9oherUDIEdfDWUA?=
 =?iso-8859-1?Q?cFSEQWLVVXy845ESSOkWz4LQyuzQV+g59lS+S3Tb9ukA1+kiPevdYBexNl?=
 =?iso-8859-1?Q?lt3QGrsu4xG0RTT8NHVneIoTPEwYZgujj9p8xMiHSGBEo2N7Vfh7rG8KG4?=
 =?iso-8859-1?Q?l/NX80wyjvcAZ/9ReOIx6CPcqfCSNp1eHMOb3C6rRFbUhLMYjuMW9RFvkf?=
 =?iso-8859-1?Q?i73kcSIGVbojHhRJKaLyG3K94hHXhg3rmljWiez3Cj8o353WhGs8wXiGiR?=
 =?iso-8859-1?Q?odw2C5gK75OdMrDs2NAdKvhtulXYRYGL8azcOXEI7LaufXiJyO6t4Onq/3?=
 =?iso-8859-1?Q?9s+0dlsd0L8j7OpjCgVtu92ELco9TkmRnOBkvmsx2/Mtk8AYVafqdXc+HH?=
 =?iso-8859-1?Q?LAHRZhGHzLEzngDquSBrHgG3WFb3F/DUsVtETtX+OvwYgxj6t9o9Wra37m?=
 =?iso-8859-1?Q?OPdvNX4NOeq6eI4eWTFvm+Cu+w+JQAOunAQxECrXmmOUMwfEGuYmswWUMS?=
 =?iso-8859-1?Q?9xWK+5161ad4HFEu+8tRWWL79UCAcLPNH5ycjPX7PEQBN/q/4hShbIE/bW?=
 =?iso-8859-1?Q?ao8hAUPG3MXlmngSutoNIUy/H3PPo/66ry9jYkncbikANFw/O4g/7vZTw6?=
 =?iso-8859-1?Q?mTBtvuUlik2DqtI57zahLT5DI9Ctu4HyUysFbhXw5r93WFGkpBB8fyK3SO?=
 =?iso-8859-1?Q?siSGk0/zr+keOFTC+R9vPOZesM/NBLhuzQSVqFNQ3AU/9I16k43j6QunWT?=
 =?iso-8859-1?Q?IGBbBqULRFXyVQLUMYiMsz9TVN7e1qC/N1IDXNwiOP6DyWOgk+hUYLWb5j?=
 =?iso-8859-1?Q?7a/E8tpqfBEeVJSVPH0wKuKPTUZmCcXcviFW/dOm0P3vQ4rNvbOKUqUnEz?=
 =?iso-8859-1?Q?BykTo6O1W+NMmOVcJApIBvk2XK5FW+CG4Hd6DsmAy4Aq3AfbEJo/1TSTsQ?=
 =?iso-8859-1?Q?NLdU9kxHGn5GSWBeq2HZhakzQpXUJzBPP+GpRIdnQZYAkfO1h/d1?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-OriginatorOrg: rnd.de
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BR0PR01MB058296.eurprd01.prod.exchangelabs.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6d1d187b-97a6-4241-bcfd-08df56bdc2c4
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 13:01:52.5938
 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: c5b3faf1-ffdb-462b-923e-b87ffc52233a
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: clsNIGcAUbpJnysIQZNncaTPexdUqMOjxCo6F+pbwOI7t0RM6S4tzdaJ5Ww4lIlAzjK823YuwOn6K+mETJL7Zg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PR3PR01MB8037

Commit 984b5e4fe3c0 ("btrfs: convert btrfs_read_merkle_tree_page() to=0A=
use a folio"), upstream commit 06ed09351b67, was backported to 6.1.y as=0A=
a Stable-dep-of fdf56b9d03d4 ("btrfs: refactor read_key_bytes() to=0A=
remove the dest_folio parameter").=0A=
=0A=
The upstream commit expects __filemap_get_folio() to return an ERR_PTR=0A=
when no folio is found. That behaviour came in v6.4 with 66dabbb65d67=0A=
("mm: return an ERR_PTR from __filemap_get_folio"). In 6.1.y,=0A=
__filemap_get_folio() still returns NULL. As a result, the=0A=
"if (!IS_ERR(folio))" check passes with folio =3D=3D NULL, and=0A=
folio_test_uptodate() dereferences a NULL pointer. This happens on every=0A=
first read of a Merkle tree page, so FS_IOC_ENABLE_VERITY on btrfs=0A=
always oopses:=0A=
=0A=
  BUG: kernel NULL pointer dereference, address: 0000000000000000=0A=
  RIP: 0010:btrfs_read_merkle_tree_page+0x7f/0x370 [btrfs]=0A=
  Call Trace:=0A=
   enable_verity+0x4e4/0xa80=0A=
   fsverity_ioctl_enable+0x140/0x1a0=0A=
   btrfs_ioctl+0x177f/0x2690 [btrfs]=0A=
   __x64_sys_ioctl+0x90/0xd0=0A=
   do_syscall_64+0x5d/0xb0=0A=
=0A=
containerd v2 enables fs-verity on every blob it commits to its content=0A=
store, so on btrfs every image pull hangs after the oops.=0A=
=0A=
Reproducer:=0A=
=0A=
  truncate -s 2G bt.img && mkfs.btrfs bt.img && mount -o loop bt.img /mnt=
=0A=
  dd if=3D/dev/urandom of=3D/mnt/f bs=3D1M count=3D4=0A=
  fsverity enable /mnt/f=0A=
=0A=
Check for NULL instead, matching the 6.1.y semantics of=0A=
__filemap_get_folio().=0A=
=0A=
This fix applies only to 6.1.y; mainline is not affected.=0A=
=0A=
Fixes: 984b5e4fe3c0 ("btrfs: convert btrfs_read_merkle_tree_page() to use a=
 folio")=0A=
Link: https://bugs.debian.org/1156911=0A=
Assisted-by: Claude:claude-opus-5-5=0A=
Signed-off-by: Dietrich Heise <dietrich.heise@rnd.de>=0A=
---=0A=
 fs/btrfs/verity.c | 2 +-=0A=
 1 file changed, 1 insertion(+), 1 deletion(-)=0A=
=0A=
diff --git a/fs/btrfs/verity.c b/fs/btrfs/verity.c=0A=
--- a/fs/btrfs/verity.c=0A=
+++ b/fs/btrfs/verity.c=0A=
@@ -716,7 +716,7 @@ static struct page *btrfs_read_merkle_tr=0A=
 	index +=3D merkle_pos >> PAGE_SHIFT;=0A=
 again:=0A=
 	folio =3D __filemap_get_folio(inode->i_mapping, index, FGP_ACCESSED, 0);=
=0A=
-	if (!IS_ERR(folio)) {=0A=
+	if (folio) {=0A=
 		if (folio_test_uptodate(folio))=0A=
 			goto out;=0A=
 =0A=
