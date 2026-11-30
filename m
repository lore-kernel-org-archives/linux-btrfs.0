Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071680;
	b=Or3D5P9wGXbjL88WbwIZRf4qKcWFjAVoTzJE1QrDhgZuwpH6M7tP1d/Gpf1YFWZWLFqp
	 jpzpRb03NL26l73wbxQn9yr4t7gkEAYpDe84tWeOCeUOe1k2G8aqWI5PSyghE0K5QWB1V
	 AP7LDAzDKpctYu4L/U7fvpTU3GHEWqBn+XJ/4QUPIkY17PCtY1IvUndoxLWe/LR0+2grN
	 p0uKZ4DJ4PmOYkbD38oWybKP39moYjLGS2GoKpOLS2Zfk4rkUhg4q9sxVYRS1aqCuQTIw
	 hEYohWHmakA7sb/XENOhefp3n6ZblQdtAuOhrRKanfmw6zlq/w3kbCnoD01SBaUudjg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071680;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=2KV9+oJBYwRMNDL8+6zltSfF2NIr+BEwbzrq3O8Fnys=;
	b=H1jG8LOP8QSkwBBkz5a3BCMkHkNM5B1fwn1W7+ARMtuO4LNiIO6W7BoDzSp43UXJUm/x
	 XzwAGtKDS9Xuj0uUnQGx/q2ECFiTDfK2dheBokMMWaBRhJAomdU2mJHnwCqNzfUie2hhP
	 ZkwJl9FzHlJgY1FDWYK6+CqWhyBXc+/T07X7rTR4+6gdL7tTYphF6B7g2/YRc55R4GRS0
	 vPhHyxQPkRw3gE2uM2+7ijy7nR7UKEOhq62RmYo80o9AaERoKvE0KCmw0fML0CDHu6o/q
	 SL/cg/XPaUaefrI+TdE56Cb+GdZGTgXh0xw9WC1yR219spT3bvfqTMwBtU+i/xs+hMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=OVw1In5d;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E69E606A31A
	for <linux-btrfs@vger.kernel.org>; Mon, 30 Nov 2026 20:47:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E69E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=OVw1In5d
DKIM2-Signature:  i=1; m=1; t=1796071677;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:IY247C79rWwl8SZXZf1KWX4qiC+T
   iXSbWcWh787zeIrz8tQm0OI5vr5L2us1aNtdJIxjvEhmc4hCcf0u+m28TS072n4MhCMZVrugpd3
   Dv0xY6qVEO/b8wdh5wB8PE1I2RWsdXDs9zdbIWPjcOae8ZclHND1CMe+r+ppBtFCp03z/cb2h3F
   0uhFU6pmginNf4o0izCxa/Iso93H2H3+7xtN4hoLkOyRJZyw/S8SyYvEHSrrTU8gKOTvTVntupB
   +dCJRgYLn/9nMt6qTxnH3lvnJ1SvV/27XYUVx8FjKUbV9RjDymYMRJF/zjZxIRnRLnmlvfhskaV
   Y0x15Dn/E/m1EA==;
Message-Instance:  m=1;
 h=sha256:
   07K4OFwZ6jCiYV75dtFFeUKs3+fvHubbN2w9WqWHqNQ=:
   +su4pgcfIX1l99ytdlkef3HYHRWGGu9CHSM0G7fCbLw=,
  sha512:
   tl+HmOcIwN/eTYJjcF1n7VMgyKjGIF+ErOsE8iGMgPaTbrdkLdDmJ7xl3xpo3aZi1p8WbrHp0L4dhTVTZ4LWtQ==:
   RP2yHt5+5OU+dSPS3v/vosprtY6HbeKMHy8rOgEsB8j9EombJhRCmLq3rqg8aV2HPxr6wSCutAZM3EJ39J54wQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796071651; x=1796676451; i=quwenruo.btrfs@gmx.com;
	bh=2KV9+oJBYwRMNDL8+6zltSfF2NIr+BEwbzrq3O8Fnys=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=OVw1In5d+6RFS00rqK1iU3+95YQMHAqvOuoOVcMP6dXoECNxyUPPxpaSVAJrVHXk
	 mH0i5RJKsV2cR/FMixsRnJomglhTGjJrDBqEMAAE+wdSC8+ckG/0tDeairakbJoDo
	 PpItc730ndH852J66XNIOUPFJl430DPe9TTTjAvoGRVvdgjs+CJ95Y/ZPzQVgj9xl
	 2xU2pzeG8/S88JT2khZYpcxVR2NcclfKGP7Sp7Hab9rKRT4Fh/kU2nXrluj2WVJTU
	 0WNPrqoUqAZyQVMcSTyJA+lLUzhDIwwzLf980xZVfsigUI2OyEW/Lc8HgZ8+Y8siA
	 SXww/BoSVSha2a+8Yg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1M59C8-1xX2M22cUu-008S9e; Mon, 30
 Nov 2026 21:47:31 +0100
Message-ID: <38aa11f8-b9c2-4f3e-a7fb-ac385cee42ce@gmx.com>
Date: Tue, 1 Dec 2026 07:17:25 +1030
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
To: Brahmajit Das <listout@listout.xyz>, dsterba@suse.com,
 linux-btrfs@vger.kernel.org
Cc: clm@fb.com, mason@kernel.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
 Brahmajit Das <bdas@suse.de>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
 <20261130182637.468143-1-listout@listout.xyz>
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
In-Reply-To: <20261130182637.468143-1-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:dQHLKV4w/ngdPb6G9yjZQjvLhyjzKHsUh+3NmKVqPgveBsBqmKY
 5yu3nXm1dx8DPXUpmjfGWrJCxJrCdMg3elhurfN7Dzqlos24ECRvQC5+BTOrOIx7o4vv5QN
 igj+iI1BzD1KPbx6eGZZThYJyretoEZxfaDekMAXie1LN226FNpwCaqFJxU3nCC0t4M2OP4
 JU5ynOs2dPXA5/o8BtS/A==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:mVII6yv58CM=;PYGrAXUdt56nU8O1oQqIXhHBeu9
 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
 Nha7Zya2ia3BGtGR5veRY=



=E5=9C=A8 2026/12/1 04:56, Brahmajit Das =E5=86=99=E9=81=93:
> syzbot reported an assertion failure in wait_subpage_spinlock():
>=20
>    assertion failed: folio_test_private(folio) && folio_get_private(foli=
o),
>    in fs/btrfs/inode.c:7616
>    kernel BUG at fs/btrfs/inode.c:7616!
>    Call Trace:
>     btrfs_invalidate_folio+0x26e/0xc50
>     extent_writepage fs/btrfs/extent_io.c:2058 [inline]
>     extent_write_cache_pages fs/btrfs/extent_io.c:2843 [inline]
>     btrfs_writepages+0x129f/0x28c0
>     do_writepages+0x338/0x560
>     filemap_fdatawrite_range+0x1ef/0x2f0
>     btrfs_start_ordered_extent_nowriteback+0x305/0x6e0
>     btrfs_page_mkwrite+0x856/0x1a40
>     ...
>     __gup_longterm_locked+0x1032/0x15c0
>     ...
>     blkdev_direct_IO+0x121d/0x17b0
>     aio_read+0x33a/0x4d0
>=20
> The program does an O_DIRECT read into a MAP_SHARED mapping of a btrfs
> file, while the same file is being truncated (creat() with O_TRUNC).
>=20
> extent_writepage() unconditionally calls folio_invalidate() on a dirty
> folio that is fully beyond EOF.  However such a folio can be dirty
> without folio::private: a pinned folio can lose its private once it is
> clean,

Mind to explain this a little more? On exact which path the folio's=20
private is cleared?

Better with a calltrace showing the situation.

> and then be re-dirtied through btrfs_data_dirty_folio(), which
> intentionally does not touch any btrfs state for blocks beyond EOF.

I'm not a huge fan of breaking the assumption that all btrfs filemap=20
folios should have its private properly set.

Can we fix the bug by ensuring even filemap folios beyond EOF will have=20
proper private set?

>=20
> For the bs < folio size case (which includes large folios),
> btrfs_invalidate_folio() requires folio::private, both in
> wait_subpage_spinlock() and in the subpage bitmap helpers, so we hit the
> above ASSERT() (or a NULL pointer dereference without
> CONFIG_BTRFS_ASSERT).
>=20
> The MM layer never calls ->invalidate_folio() for such folios, as
> truncate_cleanup_folio() only does so if folio_needs_release().  A folio
> without private has no btrfs per-folio state to tear down, and since
> try_release_extent_mapping() must have succeeded to detach it, there is
> no delalloc range for it either.
>=20
> So follow the same rule in extent_writepage(): only invalidate the
> beyond-EOF folio if it has private, otherwise just clear its dirty flag
> and dirty tag.
>=20
> Note: syzbot has no reproducer for this issue.  The fix was only build
> tested, the race has not been reproduced locally.
>=20
> This patch was written with the help of an AI coding assistant (Claude),
> from the syzbot report and console log.
>=20
> Reported-by: syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dd6f123d4060990f0f3ff
> Fixes: cc38d178ff33 ("btrfs: enable large data folio support under CONFI=
G_BTRFS_EXPERIMENTAL")
> Signed-off-by: Brahmajit Das <bdas@suse.de>
> ---
>   fs/btrfs/extent_io.c | 19 ++++++++++++++++++-
>   1 file changed, 18 insertions(+), 1 deletion(-)
>=20
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index b2739838c646..166034ec0c3b 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -2046,7 +2046,24 @@ static int extent_writepage(struct folio *folio, =
struct btrfs_bio_ctrl *bio_ctrl
>   	pg_offset =3D offset_in_folio(folio, i_size);
>   	if (folio->index > end_index ||
>   	   (folio->index =3D=3D end_index && !pg_offset)) {
> -		folio_invalidate(folio, 0, folio_size(folio));
> +		/*
> +		 * A folio beyond EOF can be dirtied without folio::private,
> +		 * e.g. a pinned folio that lost its private and was then
> +		 * re-dirtied by btrfs_data_dirty_folio(), which leaves blocks
> +		 * beyond EOF alone.
> +		 *
> +		 * Such a folio has no btrfs state to tear down, and
> +		 * btrfs_invalidate_folio() requires folio::private for the
> +		 * bs < folio size case.  So just like truncate_cleanup_folio()
> +		 * only invalidate the folio if it has private, otherwise just
> +		 * clear the dirty flag and tag.
> +		 */
> +		if (folio_test_private(folio)) {
> +			folio_invalidate(folio, 0, folio_size(folio));
> +		} else {
> +			folio_clear_dirty_for_io(folio);
> +			btrfs_clear_folio_dirty_tag(folio);
> +		}
>   		folio_unlock(folio);
>   		return 0;
>   	}

