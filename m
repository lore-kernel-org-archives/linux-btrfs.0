Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=109.224.244.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796821760;
	b=OKtqkXmSibno1nygbY9Sy8GidGK/RTUQ95L5IPjhAh12/Ly2NFkDhlUlPovdWLZ3rNWR
	 0+6PSrAgZef8EOowHxWeBTVexGHdZDx7EnykL0qOjBQ///2s9hTSXIzNb2OLeN31HT/8y
	 DkcEoEPbFR9Qm+Y9xr0/bgP0Mt+6W7bpF4tpp0mlvFEt8giZA7beQSb2gvfq1DuJuLw9x
	 sphwXDkk2lEf7Fp8ycRKvHxakO2LoieNTNgwW49xiP4i26qCa1BEcdwNqNeYOXJ01fYSd
	 RAuAUnfvkPNoQvaGjIPRKRLRx2n4+LYBrtem6124u4Yli+2vbVzLuBfcD+lp/ivno/Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796821760;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=KNYXfYIoRuJhjy0AhvKLKRISKQ9loQJuYA7pzxWwBFY=;
	b=z6SsXp1d9nUvni2Wxzx9meVpkJUA3aVWdDDzOycZFa73i52q7kJWTQmLeHqG2Wu1FNtG
	 aeIJ1vRJWq6LgYm35caI66xfpZwd45VkPj5RHXgKE4VAhSKtwlLIbU/kdvWOrEuRnNzCh
	 0bKMKoDq7nSMKMQI3M62M4+Eh/YhLvuwXj/rk1eLQRto2X0jkEUOnFRMH96oK2NvuqqC2
	 aleqL4lpl6ZyWYhG1etqfjEPgC+tQNV88JspN4KIc2bdplMpIvpftj0tmL1TICNq/14Gj
	 +g89Lqi0g31tkoQ80TkuLlDdMQchkXGlmKRVGmj7GNf+/3c5AkNUN2w3qsrHGkgB6iA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=IeNMdG2+;
	arc=none smtp.remote-ip=109.224.244.22
Received: from mail-24422.protonmail.ch (mail-24422.protonmail.ch [109.224.244.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C4B5606A33F
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 13:09:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4C4B5606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=IeNMdG2+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1796821756; x=1797080956;
	bh=KNYXfYIoRuJhjy0AhvKLKRISKQ9loQJuYA7pzxWwBFY=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=IeNMdG2+MDFYUl9LDhV68UOffVnmxtypFcntj7KNmE4VXPTDp6VpmIVQRzMQ5POAB
	 EfKm3kjcQNorequc7MmCHmmR/NV4qFSjh8E3jXAkEABYMaVgPi2jwcjkY3+gGvq95q
	 lwrWHJ0ouOOkZadtv0jk1xKCfP790SoWR7wYOYM/F7FPEQ4af9uQK4PBBC9lmK789d
	 6cXY/0N9/Qcs+CboQSbgANPNRlF25J6CYWoYHJCJnVNUt/WeghXjnp7YUVcWERpPNR
	 vpyxn70kSjByMCfjAJTN9sxMHM1odnkp5MjFzaxtmA1aeVpmpYnw/suvkhFsimRhEW
	 DarT3JvKd9UsQ==
Date: Wed, 09 Dec 2026 13:09:12 +0000
To: Johannes Thumshirn <johannes.thumshirn@wdc.com>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org, David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Naohiro Aota <naohiro.aota@wdc.com>
Subject: Re: [PATCH v3 3/3] btrfs: zoned: finish raid stripe tree zones once all data is written
Message-ID: <cBsP_beU24MRiwhMOSEwYT34TCMoVPZ-3Hi9yhl2r3F8FRf3xyQMJ80o-RpXGU__HYKiYzFVmGBZKdWZIWh-oVVM0cgiZhCX1pZCw4Xggj4=@raidlab.org>
In-Reply-To: <179681842711.3149035.15046102900716081997.b4-review@b4>
References: <20261204185957.313982-1-mc@raidlab.org> <20261204185957.313982-4-mc@raidlab.org> <179681842711.3149035.15046102900716081997.b4-review@b4>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 323cb6471fe5bc789cde874a0ee09597c792429a
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

Hi,

please do not apply v3 yet. Sashiko's review of v3 found problems in
2/3.

I have a v4 that fixes them. It is almost ready (still being tested).
I will send it once I am sure it does not introduce new issues.

Thanks,
Miroslav
