Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796692055;
	b=xBVXg2VaRHK797Ain0cOwOZLlZCZtFgim9cNqtKhgPWOKN5OcLJveVhaeyBohPFYXimg
	 Ld9MmpwX1nHa+tZjP4XtsF07d0tIfKmgBMvdBtNjISQHCMd3+sG3hLbUjQeDsVd9HvoC7
	 TsxKStGWNCu2GMEGek1DdJ2NzsB65B7ZrGNLZe6ybrahU4uhbNlp4F74XAjoQRAtP5+Ud
	 mgeN7ZmNACqSggV5YzL/bUIOXrWt5fqootk3KJVdDJxVsymuymUAk/hzMa6Qx9opCDX00
	 Xfy3rRNMz9OMmXV8CtCNQ0SANFv2uo+5ui9QwOuhocc1V9VBvDdV7z9FFrZFQ3l+waA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796692055;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=lVJ7c6NDSvbv/k8uUnKICpIIhwCqtLQFX/0lRjz3FKU=;
	b=lAl7W1qpmSRQJZhdaC9PlXzFZBNHcpKYTEvjTDwWzXD1u9O327eR5heJpgrtxFgbRZHY
	 dZBnlhurqfO9X1CK48cPQJ5XqQP7TbCSyr5C/srLSN2v1MHUIZzndJ9YuIGe64n98BiKH
	 Qq7Tk9HCjax7nPFcDESEYDWY3406u8sdXuFz0igUbAftjRXlE+ThHePaLeGx5x68Q9U55
	 jjnA8w0z58yHb/F+Z3cRYXrIMREKgSH2qOT+rocDhQLFyw5IgpOUbehjssXaIUIdgLxrs
	 L4UEfnz1QEpHyDEPHeWct2OdCSdMFOTRgnarpiockc/9RfIrcyF7EodO4RAyXiTmbBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=bur.io;
	spf=pass smtp.mailfrom=bur.io;
	dkim=pass header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=aBuC6nWL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xWcEbHnT;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8193606A31D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:07:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8193606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=bur.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bur.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bur.io header.i=@bur.io header.a=rsa-sha256 header.s=fm2 header.b=aBuC6nWL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=xWcEbHnT
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id F30761400044
	for <linux-btrfs@vger.kernel.org>; Mon,  7 Dec 2026 20:07:33 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-09.internal (MEProxy); Mon, 07 Dec 2026 20:07:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bur.io; h=cc
	:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm2; t=1796692053; x=1796778453; bh=lVJ7c6NDSvbv/k8uUnKIC
	pIIhwCqtLQFX/0lRjz3FKU=; b=aBuC6nWLc3OQTJuWYtZ2TcuT4p47TLCQM/2Lx
	/CNlyosrylK6FhqB8Z3Umt8dyrVcWJX7JvRVu53L69FH7N8zyYkySTVaZoAXPfsn
	24/qFbITU9JhBVG9ZrPi5zTDK2bGZjSr0I22hxO8Xh4x2lax4NBF12qlmUpJ2VPD
	24bwdzM9XzL9QQD2yDs2LAxESDFkQC2xhY4fAu0LAFvYhbXlacQH/0g6oF2mvQRL
	4FhXVJzPRZWmrpQPNpEZ+kNI6VimxuMYDyCOa+ckFkIEvuGH+RuLmPQnXGN2Hl2m
	GlqaI+VJQFfN6MVkkCNg8DJrQmh5Z2cRsKkO9WhgCIaTCJx3g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:date:date:feedback-id:feedback-id:from:from:in-reply-to
	:message-id:mime-version:reply-to:subject:subject:to:to
	:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796692053; x=1796778453; bh=lVJ7c6NDSvbv/k8uUnKICpIIhwCqtLQFX/0
	lRjz3FKU=; b=xWcEbHnTmn2xBkRduG5vCNJ8PcW1p6FtIwyB1lzFedzOBMWtVAz
	33rL1BTD+Zac/YrZbGMN2I7ECSlmJMtdDyDPIEnAaCfjYyMqcs+X5nXJhXR9iS1S
	bMzZ26IhcN+fsC18rY5d4lx1FKju1hGgkx+guYhLFuPe43VEWIU8IO/eCUfm8Sj0
	sPkmtsPpnLqqVp5XMED9NalEnpEFdSnBAs3swqO+vj/26Jb+7omdy7evOa0BdOt4
	uHaXhflb8gsDYJAfAZ4+u2Q/biIDmZWlIDtToXoJhsU+AqwctdTwZLk+cdyUqmlT
	VcMw6N81J1JINMa/QAOPNfJmUee0H1qB5cQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=bur.io a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796692053; d=bur.io;
	mf=PGJvcmlzQGJ1ci5pbz4=;
	rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
	s=fm2:rsa-sha256:tAJGlDeoYv3lhVbvvyJWZPFbUP6+m5NFrKoY4qw52miscFV
	gaXt3ZrPXLrB3HyFD7K2omHKYllqCCdWkfDdzzw1Dlj0bIyAldNtGP25Oj/FkcZJ
	9etqE0GukYF+dMjSKP41X+eKM8kcLDA4lRATT/+TSND5qLF3Uz2CcdA2zx9UH+r6
	GLI3abnzCh+lYrxlI/7w1vXfd+3XHawdVf43JjYU/XTfsbRH7xtpgRmN3rz4zxZz
	IcyZZ8ewaanW2HFnAYOgxxLZkbrXW6nuYlp0YTE0gLsQBcC8mM0XY1neSKaSuDL0
	9T1m9zZqH1CFdwtPzLwECHj9k5bxGOlXn1cXf9Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=8;
	hn=content-transfer-encoding,date,feedback-id,from,message-id,
	mime-version,subject,to;
Message-Instance: m=1; h=sha256:Z7gzc0v0skKO8VSc6c4Fst3JONzL4JT9JsoANWxN8WI=:B3oVZP1JszDswZomSsIJbcgpsqxPIAnEu1UXnlQR61o=;
X-ME-Sender: <xms:VVgXa6Q8dinlV6OE0Ie3ilm-DMGXV7M5T_PET_X6obtMZ6-vPn5Hww>
    <xme:VVgXa1zJltlbY9jbLARLNAM5xd8Ke5TT6Stj3_tUwwnv14t_IPqlG5yoLpuIbjda9
    Y067yT6aYFjfjuL-bFRGtWWtiggMt8kvklvMSiDP-07yhlPeeI6TAE>
X-ME-Received: <xmr:VVgXa1daNbtAZ1TZ4y3J7Q8aXTxVb7f7L4PkdNSY0Mb1w97yI_Z0Jfpj>
X-ME-Proxy-Cause: dmFkZTGVjF3gitHwFPD3KaciBruXq7Q8Cpimant8DKGRoXwGxqImvQtKKPj2tkXiflb244
    WxnLCJ7doNaQcnhB/nq0/DeFlLwpven+Eul3tKOPXX+rZLkOg+F/TOG6R/G0X66p/AOrLC
    ZhkLAHbBDFRiOjsMa52uAPMJLBiuPqGHbBIWvCtc5XjEqh/+JOTW0wiTd0DppZ7Cd5EXZE
    zACSz2FavMkEsRlecjfyZF2LwIp0i5QjVetBvXuo28e5ZlZWoLvurhHTTK4rBsuVpodhB4
    hd6FDPowPycFjXoNM3Pl90Kz847Pg351hBu5Ow+28TWeSoLhyY3zymGACljMk4T8awv2XR
    z9ci7dn9A9y6HYLX29PPNmzhhwUlona12fFUzfBKLni5TCVeKFsoemNGHfPHuux58TpJdU
    klsYuCSRNlVRgvnYdLBsxq7+zDKkEM5qmR2ARU9vDDtunwN1D858Fi8Fvt+toUpsJe8am2
    mcDO89+ayFMNb0ilwr9SsXOvhJNVzFBlGLQjJiu2h08+SmoQpfWrOinDtXC5YgnR9rmuDe
    wbkG4eX/VMmfabyeWK4gjOs50ztgB2qexoQa4j4Ony0hnsByzhluWnPzqh1P6qdygycJj2
    7dFUMdwRfaiR0nbf6y4GcHOr44tOqAyDNOcV/ArKNp+dXgbg0m8L9XZeMHvA
X-ME-Proxy: <xmx:VVgXaxLq74bp5fhSIzNBDlG-VZGPm3M6t2YtRvv5kZwIhn2OduzHTA>
    <xmx:VVgXa2FT0U4aYgLR0k3QPCNHBD1aWF9XMHk-kaJStyUZCKrGJBE7HQ>
    <xmx:VVgXa7qRDTnIXhu8U0w5DySJ5u7VSh-cHQQjZrE-N4gk7ow-uTt_sA>
    <xmx:VVgXa_TawPpdJWGyfh12VOuFX3IHC7r8kbdY77grwJvzKh75qbXAyw>
    <xmx:VVgXa2VWxcv7-Mn8mlRheEntJ4kf-si5NU4eRSQgYf7piVlFYUX5ZvP->
Feedback-ID: i083147f8:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 20:07:33 -0500 (EST)
From: Boris Burkov <boris@bur.io>
To: linux-btrfs@vger.kernel.org,
	kernel-team@fb.com
Subject: [PATCH 0/2] btrfs-progs: a few improvements for csum holes
Date: Mon,  7 Dec 2026 17:08:24 -0800
Message-ID: <cover.1796692008.git.boris@bur.io>
X-Mailer: git-send-email 2.56.0
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

One fix for check missing csum holes and a new rescue feature for repairing a
known block csum directly.

Boris Burkov (2):
  btrfs-progs: check: fix missed csum holes in count_csum_range()
  btrfs-progs: rescue: add new command write-data-checksum

 Documentation/btrfs-rescue.rst                |  22 ++
 Makefile                                      |   1 +
 check/mode-common.c                           |  10 +-
 cmds/rescue-write-data-checksum.c             | 216 ++++++++++++++++++
 cmds/rescue.c                                 |  55 +++++
 cmds/rescue.h                                 |   2 +
 .../078-missing-csum-before-csums/test.sh     |  33 +++
 .../077-rescue-write-data-checksum/test.sh    |  59 +++++
 8 files changed, 393 insertions(+), 5 deletions(-)
 create mode 100644 cmds/rescue-write-data-checksum.c
 create mode 100755 tests/fsck-tests/078-missing-csum-before-csums/test.sh
 create mode 100755 tests/misc-tests/077-rescue-write-data-checksum/test.sh

-- 
2.56.0

