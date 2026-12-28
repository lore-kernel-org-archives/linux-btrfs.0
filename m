Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798498943;
	b=TCg2bTLop3AtiK+l/tnS2ZSNd1S6AVIRP5TAChZROHV/Sql7PXV4sd076DXexe/ht0zr
	 WpFIBmzzYtfGP2JY4CwKXGJB4oWNTR2a9JEeHZFHMQE1CXQbJ20oYfS0hlWm+pTAJRAHk
	 n2c3NIL/pLLPwtcLrU3/FT+ZEtMkuSd8cz8r6xrfdb7e/OBll2rRWI1/NoFABbUrL2Vmk
	 bDuI9hrPIHR1AIMv+8yVejQgoSPR7puPu/X6UA8u9I8cbhYBrGCCnk4z+wVj3koT75P8Q
	 Ei86Z2cZicn5L5WY8elp/acQnqRzAlu8LP9LP/hHyBqJQMhqhm60cZBL9xBQxVZVAoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798498943;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=IpDLZJhZctH3H95bwxlVYZ/f3oJsaZmaTv80qKMhHnY=;
	b=dZUTy2uUTb2eQ5p1plQyfueJ4ykuvciBh4D0AK0+L5IPv/DGoXWfp+yfh0G3dyyAuA8E
	 nSCohzkemyL0ZpUnsmRcDnK/+n7x7btatU4x3RqN9LeA7OFGEKIZrhMz8at1yIVsqq8AW
	 hg+JJdbsUtIG36xs3uzegOczeqILdcS/yLMXAEDAUIg/xlXdtQmiqzKusrIVtNAe6R8fX
	 8kEEppWX+OQqufsoEOdetMj3el0i9KTFGCV/HP4vm+2RXzZqWbqX0NSO2fj4L5GheMuDV
	 IZBtHR0CigTymc6i4IBxm8ZlhiSnJRKkLZNlVjHRuukcLILhGsrAu4Zmn73Ba+Tpx6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=lempert.fismus@web.de header.a=rsa-sha256 header.s=s29768273 header.b=NerMNg+N;
	arc=none smtp.remote-ip=212.227.15.14
Received: from mout.web.de (mout.web.de [212.227.15.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3D95606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 23:02:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3D95606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=lempert.fismus@web.de header.a=rsa-sha256 header.s=s29768273 header.b=NerMNg+N
DKIM2-Signature:  i=1; m=1; t=1798498940;
 mf=PGxlbXBlcnQuZmlzbXVzQHdlYi5kZT4=;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=web.de;
 s=s29768273:rsa-sha256:BcTyDXCheAtPRPe4GVb1r+wg1rDg
   1jhNlU3YzC4Y7KCB0akSfe87G/hBUux2bH1XMtphEZnCmql1P37i08fvySdtqvWcF/an3i1w/KE
   IP4H/xkh+/X2j24LBG3vn/Iil46Lbg3hIqPgUl44b+FsBoQlG5t57D3/p+6P7Q6/yoQDp9q6rQP
   F6xgwbhl8Z832W2wSWXvogHmpgC6qoPhSwgkMJvhMLh1vJ62sWCpBke3tpnAK/N//3Y+Tud1nEi
   lyt3/2dI/fFZIxxTTBu9bXhCP2cFxb4MeKw9dORdsEiVFtuJXWlg9kXZ3KaDm+Y4WI6aHNl2sWY
   jIZ8MkU1eOQQ+w==;
Message-Instance:  m=1;
 h=sha256:
   f8Ytqy03YHkRfwzyjfCW/9+pSILPybJncjqOiKJyc68=:
   EDEynM/vUbqtiGS6abTaDEpFhClRoDkbBMNjEknCP+Y=,
  sha512:
   hi5SNk1dLTctwCa51mVQbaC0xv+GCNWiV2vGzWqgsrO/knbF1KWAwTVM5Cpo6V1USZ7KLIAmyc75W6tpclw1dQ==:
   drcSbBw7a4VnfFpW1ZH8Ub2ZoSeyHbTgA4TIN7FW61U28iBohsuuP2xf21mRhIjmEqFWN9O68nzfJ4PAprXi3Q==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1798498938; x=1799103738; i=lempert.fismus@web.de;
	bh=IpDLZJhZctH3H95bwxlVYZ/f3oJsaZmaTv80qKMhHnY=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=NerMNg+NuoTzJ7daFOmf20W+L774YvZ9dXSlLJ0tU/u8ZGbs7Rah+V1IL9D0GZZk
	 t8qGNsqgEa9NLOfzSq/D6ykbjuyxsGoSqVAZmpTwnU6dNZuNRTYZHof2AzmOdA1Zg
	 XrL7RQCAj5G2PYBs1eF2W5z4C+yCxC9h2kzf5NDBe/1y3kF7IdmWKkRXjQFMWeov/
	 JQBz7I0TdQLP7tQJJ2rJatLXKMvBPX6MaBPrU2CcgkcRzS6YeMf6SvFhTwj9kWiGS
	 r9+iMIU/DcPhYJnWNJSDRcpo0ABLgFIg8TXeteyD5ZSTFY6wlda24xrieNqsCmDNO
	 9JQ4IAVGUSvbDRk1tA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MzCEB-1yUFVy2o4Z-00uF5B; Tue, 29
 Dec 2026 00:02:17 +0100
Message-ID: <766b52cf-63df-4dd0-a4f7-112497fb1498@web.de>
Date: Tue, 29 Dec 2026 00:02:16 +0100
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC PATCH] btrfs: [draft] fix raid1 fsync durability loss when
 one mirror temporarily offline followed by an unclean unmount
To: Miroslav Cimerman <mc@raidlab.org>
Cc: linux-btrfs@vger.kernel.org, zhangboyang.id@gmail.com
References: <e3c559d4-a490-43f7-a032-a862d0c92e23@web.de>
 <20261228023403.2699989-1-mc@raidlab.org>
Content-Language: en-US
From: Finn-Rasmus Lempert <lempert.fismus@web.de>
In-Reply-To: <20261228023403.2699989-1-mc@raidlab.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Provags-ID: V03:K1:uSV0E7ipVDypH2Kk5vdBBxHvP+Vs8t9XQ4O+dYAMu6ouMAwZxIR
 0sIHWvvn8crQfWlOoNff67w3LHrq7+w58yU49E1dYYdryzPOJMs0u+uh1yJqLei3w6C9ste
 0bLG6uTbTUx6c97khPbyWGMb+W9oOBfIHaOw49agS0OLpN+S91AdTs7eOXq8UhsgGgForCp
 5ire11R+jn7rYeo73YEQA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:bsTjQUcMtvo=;do5Nhj9SIsLGHjd+AArtAidp6KY
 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
 QHxDrJB9JqtnHy1+FuhDvS6X

Am 28.12.26 um 03:34 schrieb Miroslav Cimerman:
 > this looks like the same bug that I sent a patch for recently [1]. Could
 > you test it?
 >
 > Also, Sashiko found two cases that the patch does not cover [2]:
 >
 > - a device disappears while the filesystem is mounted
 > - a device is missing at a degraded mount and is back at the next one

Hi Miroslav,

I tested your patch on base commit 754436863abe in a QEMU VM (TCG),
20 runs per case, without and with the patch.

case                                          unpatched  patched
your reproducer                               lost       ok
devid 1 fails all writes (dm-flakey)          lost       ok
devid 2 fails all writes (control)            ok         ok
devid 1 removed while mounted                 lost       lost
devid 1 missing at degraded mount, then back  lost       lost

All results were the same in 20 of 20 runs, fsync returned 0 in all of
them, and I saw no kernel warnings or BUGs. In the lost cases of the
last two rows and of rows 1 and 2 (unpatched), mounting devid 2 alone
showed the new data.

The last two cases are my own construction, not taken from the Sashiko
report:

- removed: null_blk power off for devid 1 while mounted, then write,
   fsync, power cut, both devices back, normal mount.
- degraded: write a file on both devices, unmount, remove devid 1,
   mount -o degraded, overwrite the file, fsync, power cut, both devices
   back, normal mount.

The devid 1 case was rebuilt with dm-flakey, it is not the script from
my report. I can send the test script.

Tested with help of an AI tool (Claude).
