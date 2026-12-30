Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=79.135.106.25
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798593531;
	b=WSGJkDMCes3JawBwSS1h/B6qXad3O/q3CSfMhOy7lOqaL+H4AU9rabFeLGcfGXRXcftu
	 Gsyt4KyTnEhEAMkZ6R+tF8JpmW4IvwF5mmYh2RJZk57qI9Ikm2WhiyItsnO0jE8pgRcq+
	 K+tXCQIiZFH09ZoBXXimKF9/qC5OZ37D+OzKspf7lBevrA375WYSE09b6+9zR1ILSJQs/
	 dWpgN3IfbYAhxtfiEZzSqhlAcHi5/FSCbdzLDLRwMO0ZmNIPSpI1d8d41nAPdjNQK46cN
	 FgrTgvxS82W/P+wMnW2x1hV0TFTVyL6/V6D/zk5qFEb2xLiEVMe4yqz+0PUNS0OX7SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798593531;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=r2HnQUtV9/hC2NtIKasxnqsa5yZ7cG+8C65aBZijLiU=;
	b=uxaFcXCXXgCjvU2PRZInIdjJNsoY9L5zLw0BdnnuL2lDBfi40/oyoxPzGpYx7jp20i3e
	 5wNVMUzp1FBIkcL9t/oFklE/M0UTBm145ia7UON3ufLbeJAOKdjp+FvwpgGhgsbRz88+N
	 H/H+LcwdVqoog3tcy7Ji33v2lm1IJ/hFKryrUX22bmKma0l3yOytnVbcOdH0yBlygnlj5
	 JUeWX/jqyXASXUtUT7r7aUuD24nGmcgtPoHmXdbLQo1Nv86EcaumL4ZMM7Bgc7xOiSdXj
	 ipzfRW5o8B0EOWW44yjxmj74qT2e8HBwgnsKSMEwnpBnZ2AcjyfZNyVAkq5P3Yme01A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=raidlab.org;
	spf=pass smtp.mailfrom=raidlab.org;
	dkim=pass header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=v97VN6Te;
	arc=none smtp.remote-ip=79.135.106.25
Received: from mail-10625.protonmail.ch (mail-10625.protonmail.ch [79.135.106.25])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E04B8606A31F
	for <linux-btrfs@vger.kernel.org>; Wed, 30 Dec 2026 01:18:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E04B8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=raidlab.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=raidlab.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=raidlab.org header.i=@raidlab.org header.a=rsa-sha256 header.s=protonmail header.b=v97VN6Te
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=raidlab.org;
	s=protonmail; t=1798593527; x=1798852727;
	bh=r2HnQUtV9/hC2NtIKasxnqsa5yZ7cG+8C65aBZijLiU=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=v97VN6TeKiWwK8jzg5vtzvO+Wy5vcKTAcBv4vYRMXHt8UrMw0X8/fYYlPIUSEhj6E
	 rrVF2FWNimdgwbBbub4sNv+ATBq/GE/B6LC/4ccgDHW/BlXzqWXFPDOudKYOaHiXGR
	 Lo+kEfTFXhB3lK1/Fw6KYP/+k+pA6irMVaqY5SADyxE4A5TQlL6PjdYa7DFF3Cz5Fm
	 ygwBxpGf6SwATHN+WxFvSXAQsDe+7gzCmGPZqasOJmkKhronqEMV/YbcgbTPOP7OTw
	 czncBmeGmzq5G95IOpsyhQ56L8UI9yyH7xRu2n61nUH05jWY8sVsk29UAzF6H7Opnn
	 ghBbrDLq0EE4w==
Date: Wed, 30 Dec 2026 01:18:44 +0000
To: Ciro Iriarte <ciro.iriarte+software@gmail.com>
From: Miroslav Cimerman <mc@raidlab.org>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>, Zhang Boyang <zhangboyang.id@gmail.com>, Christoph Berliner <caberliner@gmail.com>, Finn-Rasmus Lempert <lempert.fismus@web.de>, linux-btrfs@vger.kernel.org
Subject: Re: [PATCH v2 0/2] btrfs: fix lost fsync data after a missed superblock update
Message-ID: <BhQTncCREJ0wCa1wgNFkNeZbhteEj4HuWZ5Mq3tdRHmCTIfSsh6yNI_2vzXqLPYXhO-ZzRCRk-ILjSap0IWxlPNZdVNpERdeiW2w-1eR3Js=@raidlab.org>
In-Reply-To: <179859325659.1123270.9213423359690240468@gmail.com>
References: <20261229125517.90320-1-mc@raidlab.org> <179859325659.1123270.9213423359690240468@gmail.com>
Feedback-ID: 232820807:user:proton
X-Pm-Message-ID: 909587c4194b6ff31d14d936010a13acd8959ae3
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

Ciro Iriarte <ciro.iriarte+software@gmail.com> wrote:

> Hi Miroslav,
>=20
> Thanks for the Cc. I tested v2 on top of 754436863abe in VMs with KASAN
> and lockdep enabled. Three devices, data and metadata raid1c3, 5 runs per
> case. The crash is simulated: all devices are cut off after fsync returns=
.
> Runs that lost fsynced data:
>=20
>                                              base   v2
>   superblock write fails on devid 1          5/5    0/5
>     same, after an earlier good fsync        5/5    0/5
>   superblock write fails on devid 1 and 2    5/5    0/5
>     same, after an earlier good fsync        5/5    0/5
>   devid 1 disappears while mounted           5/5    0/5
>     same, 3 fsyncs after that                5/5    0/5
>   devid 1 and 2 disappear while mounted      5/5    0/5
>   devid 1 missing on degraded mount          5/5    0/5
>     same, 3 fsyncs after that                5/5    0/5
>   devid 1 and 2 missing on degraded mount    5/5    0/5
>=20
> Control cases passed on both kernels: no failure, only devid 3 failing or
> disappearing, and devid 1 (or 1 and 2) working again for a second fsync
> before the crash.
>=20
> I also checked the superblocks. After a failed write or with a missing
> device, the good devices have a newer generation than the stale ones.
> With 3 fsyncs and a missing device, the third fsync uses the log again.
>=20
> Your two reproducers print "old" on base and "new" on v2 (5/5 runs each).
> I saw no kernel warnings with v2.
>=20
> The script I sent in the June thread stops with "setup error" on v2
> because it did not expect a commit. The attached version accepts that
> too. It only covers failed writes, not missing devices.
>=20
> I did not run fstests or measure performance.
>=20
> Tested-by: Ciro Iriarte <ciro.iriarte+software@gmail.com>
>=20
> The tests, script and this mail were prepared with help from an AI
> assistant (Claude).
>=20
> Ciro

Thank you for testing my series.

Miroslav
