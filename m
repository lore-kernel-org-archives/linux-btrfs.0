Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796156844;
	b=czj1VEGBmQEovlVxG8osNfaqR78ZcLnXByLEg3g8YnRW+E5pdZ9e9t6+mjonKEvZg+0l
	 k8fifQjx/jigc0yv8EVmtGiZMWUaJQEx6hT20Z40Z54XdcrPAbFYeLLbHCU7wByvAVRIK
	 aksbT+fl815SAwv7y9Pd61O5kgWaVrQIarv6AePre7N3Db0RLu/1yPp4Gpc92AaoINgYp
	 qBoevew3e3I2Zc8rbhvaxjo9T8vAZHHhMc05TwPPjuOJiHsoM0ZyYhC6jwndX6GykaGIt
	 kHCNpejxb+CdO6CxcVPLkptef2PiB+E7MIViXFdM+jkPPMB0JKQ1fZ8RK/i0QS1iNrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796156844;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=LpcULmHiCDVtSXorJe8tph/Sei+V9Idfw77XnsluUcU=;
	b=ZEOVM9S3aEWkAv+voI4vQYd3eJA1YcFNWB1ttXet6OIXcCLnm0fxwRoT2HcKA6JQwIZ+
	 KZ7xpD2VhkAJcwoQ3pHTsLSjn+J1GMnQlqFWnIaJff6brj0VOjkG8HdWxrBSN3OBx0RgY
	 5fijtd/xEoAH0MB83aJwKwMB4ag1m3VRZ2FmUUDQeppWXk7a7PM/6famcogc0G5YyZ7Lm
	 1gIQYzFeGOL/Yb+CQGRXxjA2uoFt6vMlE6Ay0JQq75UC9X1ySMSC6OC7wcJabey9nDqIK
	 /y3/JKoE64ccnHQp+BAIRMio9vx6E5gg7s6RspyKakGu2djbzDVs5pmVU/4Bh2pRWTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=lrOA6CRj;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3950C606A322
	for <linux-btrfs@vger.kernel.org>; Tue,  1 Dec 2026 20:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3950C606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=lrOA6CRj
DKIM2-Signature:  i=1; m=1; t=1796156841;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:XBIHUhGkpUaU5SipxQip6eChoV9E
   RqzKGqRzHD1pev6qFI1Fvn+WfawBzfSeVUd3Dfh+wbKEXiyL6dNh+IwnBbjEJqbDs7LyyohvrBx
   93NyvoPh5HaO52ga++U98fWeqyEjntssuemCBgLE2TQkgD7qfp58WSbkv2rUWHTyodZ2WZHUcIU
   KXLod2lciZVPdVfDDxVdldpY51oI+8ooHmb1S8BvmIxi11yRdaPi5Aux/IGwdKcdAcgAAidsLm8
   wxcZP3/FAzTmi8SpR1F4osRaTDv46aqWbPfK73P6C/TD5n6oSh0I/tPfM2sT9ERYYgY57DbQyc9
   4/AwpsV5It2BNg==;
Message-Instance:  m=1;
 h=sha256:
   IvAY6PMAAWqi8SUhDsLnQMKQQKwzBpk3Qk7CwxG0a9U=:
   59O1CC7xbsvLk2hsqnEUaDpeTj+wILpxg4xvSki8bto=,
  sha512:
   AP8g2ddjX/Ssf8q8asfZGzW7QVqVUolYKrdMxGbdhrVM6XbTMR/eeQuIgQHF2gHB+qaS+MhvSnjfvB+nif7AOg==:
   manLBKpc5heF/3JOivjUXvqeG/vjrQb9tuztipVey3zCXZFndELiv8bWUNZxrnUSToPoXcQ+OoaBQSdgs0LWpQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796156831; x=1796761631; i=quwenruo.btrfs@gmx.com;
	bh=LpcULmHiCDVtSXorJe8tph/Sei+V9Idfw77XnsluUcU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=lrOA6CRjKx5Bv3IkABimPIyKpoaK2K0bJuLvm7RPboXoQxNIZy6q8fYTExdASbTZ
	 eWrNwsXURlC7/GJvWtJPuCEyFsEM9wSo8D7ho6NP7eX7SzOFsSYxeY1j+IBcIFnNv
	 +yD2+y3bnDl+O5XiBYAMWmlimXJbakyJm1NtZFMvVKa67lcRxGXZQstJyQP4wZWt4
	 2JS+4hoLhVoLA0sIWTNuns53KTjukhEn3XvixxuDqVKK67mYDKRB/j0BrmVO8m9Mx
	 rgHyxOu+PpqyQkkz9SUjlzn9v54ncyfRI+6ZiNxpoX2XE5iIpcyC2Emh895Qsw/zM
	 hrJ4789fnVOOPS90VA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MpDJX-1yGs0g203L-00h1DJ; Tue, 01
 Dec 2026 21:27:11 +0100
Message-ID: <fdcf86b0-4003-4f9b-a0fb-b02b1d11f441@gmx.com>
Date: Wed, 2 Dec 2026 06:57:02 +1030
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
Subject: Re: [PATCH] btrfs: don't invalidate beyond-EOF folios without private
 in extent_writepage()
To: listout@listout.xyz
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, clm@fb.com,
 mason@kernel.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
 <20261130182637.468143-1-listout@listout.xyz>
 <38aa11f8-b9c2-4f3e-a7fb-ac385cee42ce@gmx.com>
 <20261201131410.2434793-1-listout@listout.xyz>
Content-Language: en-US
From: Qu Wenruo <quwenruo.btrfs@gmx.com>
Autocrypt: addr=quwenruo.btrfs@gmx.com; keydata=
 xsBNBFnVga8BCACyhFP3ExcTIuB73jDIBA/vSoYcTyysFQzPvez64TUSCv1SgXEByR7fju3o
 8RfaWuHCnkkea5luuTZMqfgTXrun2dqNVYDNOV6RIVrc4YuG20yhC1epnV55fJCThqij0MRL
 1NxPKXIlEdHvN0Kov3CtWA+R1iNN0RCeVun7rmOrrjBK573aWC5sgP7YsBOLK79H3tmUtz6b
 9Imuj0ZyEsa76Xg9PX9Hn2myKj1hfWGS+5og9Va4hrwQC8ipjXik6NKR5GDV+hOZkktU81G5
 gkQtGB9jOAYRs86QG/b7PtIlbd3+pppT0gaS+wvwMs8cuNG+Pu6KO1oC4jgdseFLu7NpABEB
 AAHNIlF1IFdlbnJ1byA8cXV3ZW5ydW8uYnRyZnNAZ214LmNvbT7CwJQEEwEIAD4CGwMFCwkI
 BwIGFQgJCgsCBBYCAwECHgECF4AWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7o8gUJFKS8
 OQAKCRDCPZHzoSX+qAogB/9C5ErH7KGAGpcLPte3Wcfdt3acCkGAuMpCjqOt8BVw30mX0kmF
 SRo2nODjz8YsYhWR1T8L3ylANAS/IGIJ64idBmObaqGHQn845nXLIvG33LqMsAGXmOJdRgTT
 BnBA+QFCEIZpo7L9Qt1dOQdHSpHT31Ta1kKsbDm582KPVBl6KRcJJBnjudIerOA1/L/zEyDa
 YjIfHIcvuM3Xm8AS00iBpsmc151QgCPljqnSRXBiup9C1oMgVlaROhY1iDam4UIQB6glkHQs
 LZhUmFDNimX5LxfOzi2pFJSjJvPclRZVX7Sq6XhK/OFb6IvswN7i0nUYZMQfuGDNqGn70ic3
 AQImzsBNBFnVga8BCACqU+th4Esy/c8BnvliFAjAfpzhI1wH76FD1MJPmAhA3DnX5JDORcga
 CbPEwhLj1xlwTgpeT+QfDmGJ5B5BlrrQFZVE1fChEjiJvyiSAO4yQPkrPVYTI7Xj34FnscPj
 /IrRUUka68MlHxPtFnAHr25VIuOS41lmYKYNwPNLRz9Ik6DmeTG3WJO2BQRNvXA0pXrJH1fN
 GSsRb+pKEKHKtL1803x71zQxCwLh+zLP1iXHVM5j8gX9zqupigQR/Cel2XPS44zWcDW8r7B0
 q1eW4Jrv0x19p4P923voqn+joIAostyNTUjCeSrUdKth9jcdlam9X2DziA/DHDFfS5eq4fEv
 ABEBAAHCwHwEGAEIACYCGwwWIQQt33LlpaVbqJ2qQuHCPZHzoSX+qAUCat7pCgUJFMw7KQAK
 CRDCPZHzoSX+qEjbB/9crFFjips2NKxkt2XUutUIKjBoUlg/xCeFIj8PsTuJePhrV9HzgKsa
 rJgSqo3t78oQWmeaP9WPoDYjfhOkQXEs+G9UwHe/LENm70+Q1jrwY3nlcR3YrkDCJ+EvMZOW
 ackgcOYn46Iri9DN91FbSTszPMnwHi/nf0aeJXicO9krrY5C8mUxv4CSKeKSRg/5BR59uDiy
 9CMRHDtIDnpDWaLOXtUeowCdiC5O/jA571PMFx3Aolc7g4SSyNbYodblCBOdJrh0CVm2LlQW
 3SXrvFpSAw7LMVDgsS8pTRt4A11eTIS7mz0zqafTohXP1wt+575IBHK5ZpThQb+PzSQmxAqa
In-Reply-To: <20261201131410.2434793-1-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:ijCwq85pWAvH/K3/gfJWXKeOExLr/lWPMyzyvC8DGr/GSDSPiiJ
 5lIgo52htM3LiBI3VFqTVmE8oA1qtLy98aIDbjaI+vF9/u1bct2lqkTxPbMJCXmO0aOkU9/
 M0Wn80SJqGlJAM0g5xxejmwpTNeLKfKizCC3GnPpu0hqX17Emo1ONZgqgT67r/aOTkjPuF1
 CSLN0DnYR518grhtJWxIg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Me8U8YimKIE=;w6u4LH+rtCMDUGcjR+OVpBRoj3/
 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
 JgPCk34lA==



=E5=9C=A8 2026/12/1 23:44, listout@listout.xyz =E5=86=99=E9=81=93:
> On 2026/12/1 Qu Wenruo wrote:
>> Mind to explain this a little more? On exact which path the folio's
>> private is cleared?
>>
>> Better with a calltrace showing the situation.
>=20
> Unfortunately the console log doesn't show where private was dropped, an=
d
> syzbot has no reproducer, so I can't give you a trace from the actual
> crash. From code reading, a pinned folio can lose its private but stay i=
n
> the page cache in two ways:
>=20
> 1) Partial invalidation in btrfs itself. For a range smaller than the
>     whole folio, btrfs_invalidate_folio() calls btrfs_release_folio(),
>     which only checks dirty/writeback:
>=20
>     truncate_pagecache()
>       truncate_inode_pages_range()
>         truncate_inode_partial_folio()
>           folio_invalidate(folio, offset, length)
>             btrfs_invalidate_folio()
>               btrfs_release_folio()
>                 __btrfs_release_folio()
>                   clear_folio_extent_mapped()
>           folio_split_or_unmap()
>             folio_split()   <- fails, folio pinned by an in-flight O_DIR=
ECT read
>=20
> 2) Any failed large folio split. __folio_freeze_split_file() calls
>     filemap_release_folio() before folio_ref_freeze(), with no pin check=
,
>     so a split failing on a pinned folio leaves it without private
>     (reachable from truncate and from migration).
>=20
> When the O_DIRECT read completes, bio_release_pages() -> folio_mark_dirt=
y()
> -> btrfs_data_dirty_folio() re-dirties the folio. If it's beyond EOF by
> then, nothing is attached and we get the reported crash. If it straddles
> EOF, btrfs_subpage_set_fixup_dirty() would dereference the NULL private
> instead.
>=20
>> Can we fix the bug by ensuring even filemap folios beyond EOF will have
>> proper private set?
>=20
> Agreed, that's better. For v2 I'm thinking of making btrfs_release_folio=
()
> refuse to release while folio_maybe_dma_pinned(),

Would that race? E.g. at the time of btrfs_release_folio(), the folio is=
=20
not yet pinned, but after the check, GUP pinned the folio, resulting the=
=20
same folio private cleared problem.

I'm wondering if we can re-attach the private structure during=20
btrfs_data_dirty_folio() to close the loop?

Thanks,
Qu

> so any folio that can
> still be re-dirtied without btrfs knowing keeps its private. That covers
> both paths above.
>=20
> The remaining case is the full invalidation extent_writepage() does on
> beyond-EOF folios, which clears private unconditionally while the folio
> may stay in the page cache until truncate removes it. Would you prefer
> to skip that invalidation for pinned folios, or to re-attach private
> there before invalidating?
>=20
> Thanks,
> Brahmajit

