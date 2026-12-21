Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=94.142.244.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797885055;
	b=Cx9DfApT4unR9Z4UU3ZwMoxuGoftVqe1lGKQ2TtBnlCqraeX3xlvCcxUWUWmN31ntyFt
	 p6b74F7Ao7IekyyeF6cnIcvm7p1k+/F3GG1M3OggzBVx2kNdRRgN6/DRzM/61eOeQo8Su
	 HDqPh2d7aWGoexzokpJ83HGFm6XxYWP2st32bl6Cys9G3fNnx8Qtamku9DA4QZIp4Moup
	 Vgdw88q7piX4nnN9Y2RrjMEj07q75shqkPZ81686QMwfIJepgiln4q7Yiy1mZqor+QJ7x
	 CkGbTd3WKSP8aqqFISL/+3gwC7VVGNff8xoGxzJkPquWuiEzZv7ELDzm2LeZ98niVEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797885055;
	h=DMARC-Filter:Received:Date:From:To:Subject:User-Agent:Message-ID:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=yFg8Aig7gkv1El81Rkj5+hR+38XNJHT35BtfPt0K3nI=;
	b=ocf53kJWew5sbWLDtSdwwa0k5Hlxsk4crLZUaTkNf9EJXj8kdnGZWWPXFpB3qCxCd+De
	 K6DqevpG4LSL1Xagq7LVj9F7G5cYZztbnsswT+XHDC64jTingjfNoJPdJc9o68PxvEt54
	 yMXri7K1q5r8psONI7cv7U9MHO+NfImG/MGOlqtHfaIv8H80lNqVSVXsP3IApgk8IuHsf
	 XdTrC5v89u6tyCe2IPTePhs9FtDCCeUCOwAEQ+7smzDFYE8FeNcII9r2Ijt/jnNV22BNK
	 0eEvCJ+SWWaXy1vCFXAh8l8BhH4PGovDPcwUPvZllN3HYywNsYYogqUWJ7Y0XNg0Psw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=eaterofco.de;
	spf=pass smtp.mailfrom=eaterofco.de;
	arc=none smtp.remote-ip=94.142.244.3
Received: from ap0.dcg.cijber.net (ap0.dcg.cijber.net [94.142.244.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3E4A606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 20:30:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D3E4A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=eaterofco.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=eaterofco.de
Received: from ehlo.thunderbird.net (2a02-a45a-33e7-1-cd1-b2a7-c6ae-fa2.fixed6.kpn.net [IPv6:2a02:a45a:33e7:1:cd1:b2a7:c6ae:fa2])
	by ap0.dcg.cijber.net (Postfix) with ESMTPSA id 4jtVJY063WzV1pX
	for <linux-btrfs@vger.kernel.org>; Mon, 21 Dec 2026 21:30:52 +0100 (CET)
Date: Mon, 21 Dec 2026 21:30:52 +0100
From: eater <hello@eaterofco.de>
To: linux-btrfs@vger.kernel.org
Subject: btrfs not recognizing reconnected disk
User-Agent: Thunderbird for Android
Message-ID: <7D53D77C-35BE-43E4-9C0D-B244DD395FF9@eaterofco.de>
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain;
 charset=utf-8
Content-Transfer-Encoding: quoted-printable

hello

i have a sas backplane that's a little flaky, this sometimes will cause a =
disk to disconnect and pop up under a new name (`/dev/sdf` =3D> `/dev/sdl`)

only btrfs is hanging for dear life to `/dev/sdf` and after running `btrfs=
 devices scan` it'll throw
`ERROR: device scan failed on '/dev/sdl': File exists`

 how can i let btrfs know it has a new name?

