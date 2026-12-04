Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.22
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796426233;
	b=dhZ7CNYyR+2G6P8MukMLRNwHyQh+lCdPTsnMxglH7X2s3X2QqYlucBAPjgkCPq7sPyo9
	 6J++BUaxQmKbl3OwnsEvCZECZJaQwnfgh7qQCh17HdACajwBPhmPlcM/egUon2s/gbfVR
	 KXHCjmmP/2AxRfp/WbcPvbLORNgLBuGPx56FLqkEoNqBPJRmlqsLvyGhnamx9h2ImTupv
	 l5QQjK3qqMNWtutOgIG/GOjBMVz8UcwazLYaUT1S6mjNkfiAId/1TyVTtM9qyChvaGp7b
	 JDoQEZjKTA3aZdo9y7JNHMPo/oWx8EYmwCNaZK0Lqk2nK5k7XDsk9Z9PBUlCwiJHsGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796426233;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=xjuZrdDIWtUQSSGphFCKt8VYP75TgKAC2hvcZyhP99s=;
	b=hwVIROzEpPUyvXJh/OIAoEgr/2B5bNLBzQKRtbo/kPDuqZ1w7ATQew8lTVriNevBXnZl
	 NxIZmEGv/D93xJVAJVSMOjhVx4u/BGf592VgSPh+WNF+3wHRINtOrv+d28hupt7OjA5rY
	 sSbKrvg+riGc5X9YAOQpSiVH63SsAjBQVpdmMYg8VoKHqLcMZsV72joMt8+bU9kLHBtji
	 lYS+Hibjpz7Q6hbtfpn8xmIBEY8q5cJaUrrQI3GSUhdGNMWVb/Zb6lyiDKBM7XXgfsHl3
	 4wIadvC/tvpfwg6HmhcE1Rus5ChVq4alZsZRApf1frP/HlID81uUDCIiV17pSHkObzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=oOnWyhk9;
	arc=none smtp.remote-ip=212.227.17.22
Received: from mout.gmx.net (mout.gmx.net [212.227.17.22])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53367606A322
	for <linux-btrfs@vger.kernel.org>; Fri,  4 Dec 2026 23:17:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53367606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=oOnWyhk9
DKIM2-Signature:  i=1; m=1; t=1796426230;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:dolziQhCC23Poprf7ZQKXSlCX98e
   cysj24iVALKLrgw3RRE5bUJkCIZDVC512dLySIWEF3rAkveRebkCYZhmAmjSFVE7crgNprAtIQg
   ZC7Ch/AL4Honnsw1zWrBh0VoXfmVt+6fUUN3ltOvdl0CbvvOFP0dieNeas7i1sebQPXQh5075aO
   AzF+7daSU0kiJSUJY3iyMhRt5ld5XSl5bs8wxjyJZvY76KrLGxpaRGygN9b8EpHy2v/9Hx8LHFi
   XstdV8tf0dEj1jlYBZWoefWliQjRE3d3Swak9s9wVwdrj7Zd7VfDStnHBprSOtJQcBNUWMrq84M
   Yb/zXZb0k48lrA==;
Message-Instance:  m=1;
 h=sha256:
   xbCWRUbN28Knt57CDP9b+VEJSyNhFEIqb9RiQZehvZ8=:
   ld/kTecGv96NZtG83JUDCRzFRfbQbwCSXCP18ORM8ko=,
  sha512:
   cJiVkOIcH1hQ+/cyLcASwuw5iy1FKNo+DM1biDvqlERkuBvMQQjfWElqqvb/zMcbXmNMTQjydvR7cYkrMsZNnA==:
   YkwYfZi28tGgK+uUtaJHyL1eVndCtImlu++E9oNm0hKfW0mF01ptZxRAnnkhVJA4rfCL6N+fAcFn9HSCqpZfdg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796426213; x=1797031013; i=quwenruo.btrfs@gmx.com;
	bh=xjuZrdDIWtUQSSGphFCKt8VYP75TgKAC2hvcZyhP99s=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=oOnWyhk9RMfYU2ji/x5E1Q7hPilg40KSy0W4ffmo3DZgIWLZpMxFJyFaE0TjnDTW
	 kS82SNcS+r5R6xZUSpmJwyxj7zHF+uedWGg7+KNvl/+61MIglKqCYpkZ82tJvJpgu
	 /lou7GVNeHxtiKWu/KRf2ld3ko4aTRQD94Z8YXN7wg1oxCXodb9e3J18AcqlJuTTM
	 +njjXnf3vlkxXDhiWYxGcIKZynHSKaTDlU8645mqvnQAWvPFRh9PB50bI44ropTmg
	 DTDXBgmmr1I1WZR1rc+ywy4+29sCryQ1ttWHLtK74dXQo567BYMLXMH0qK98w7CBx
	 L9xeHiDdEqQCgcBwZw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MkHQX-1yJhhl3Kh7-00p2VO; Sat, 05
 Dec 2026 00:16:53 +0100
Message-ID: <8009b825-b364-4066-a549-f77f4f688123@gmx.com>
Date: Sat, 5 Dec 2026 09:46:47 +1030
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
Subject: Re: [PATCH] btrfs: subpage: do not end writeback of blocks owned by
 async submission
To: "Harry Yoo (Meta)" <harry@kernel.org>, David Sterba <dsterba@suse.com>,
 Chris Mason <mason@kernel.org>, Nick Terrell <terrelln@fb.com>,
 Qu Wenruo <wqu@suse.com>
Cc: kernel-team@meta.com, linux-btrfs@vger.kernel.org,
 Boris Burkov <boris@bur.io>, Leo Martins <loemra.dev@gmail.com>,
 stable@vger.kernel.org
References: <20261204-btrfs-subpage-writeback-fix-v1-1-89e375d29668@kernel.org>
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
In-Reply-To: <20261204-btrfs-subpage-writeback-fix-v1-1-89e375d29668@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:CWB0EFsafIAfnZ5FFuYK8eFMWYETFhwiPtkYgqEFyXYzQe5ZI/M
 Shz2IKuc0fKktdzo5x3AwRWiPK+5z3uQh6Ua9tmx5gxDBshuCF1SpdDn0WivlWKa3GddZP5
 oNoLIICO4PCkeNjFRoG42WrZZQUSRzmHRseeui4Zm/UyZqDPs4zP/X20Ej6sxEwy8oyW/wK
 56G9csrYirmatOJtLtqwg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:xWmVRfly334=;x5RAi30/FGf8oaTLW+GYD4x9tHG
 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
 H/St8P0BilMJHvixK0D/f2s2



=E5=9C=A8 2026/12/5 09:40, Harry Yoo (Meta) =E5=86=99=E9=81=93:
> In the Meta fleet, we observed hung tasks on ARM64 hosts with 64k
> pages, where a task waits forever for writeback (btrfs, 4k blocks,
> compression enabled).
>=20
> While it was observed on ARM64 systems, it also reproduces on x86
> systems with large folios (which was introduced in v7.2) on btrfs:
>=20
>    INFO: task repro:246 blocked in I/O wait for more than 30 seconds.
>    Call Trace:
>     folio_wait_bit+0xda/0x1e0
>     folio_wait_writeback+0x34/0xa0
>     truncate_inode_partial_folio+0xa2/0x3b0
>     truncate_inode_pages_range+0x240/0x480
>     truncate_pagecache+0x49/0x70
>     btrfs_setattr+0xd1/0x330
>     notify_change+0x380/0x570
>     do_truncate+0xc9/0xf0
>     do_ftruncate+0xa2/0x1a0
>=20
> The task hangs because the folio has the PG_writeback flag set but
> nothing clears it, ever.
>=20
> This happens due to a race between 1) a truncation, 2) writeback of a
> folio, and 3) the async compression worker writing back other blocks of
> the same folio.
>=20
> When extent_writepage_io() doesn't submit any block due to a truncation
> (as every block subject to writeback is beyond i_size), it clears the
> dirty tag of the folio without actual writeback:
>=20
> 	if (!submitted_io && !found_error) {
> 		btrfs_folio_set_writeback(fs_info, folio, start, len);
> 		btrfs_folio_clear_writeback(fs_info, folio, start, len);
> 	}
>=20
> However, the task performing writeback on a folio can race with the
> async compression worker writing back other blocks of the same folio,
> when both find all of their blocks beyond i_size.
>=20
> Task A (writeback)             Task B (compression worker)
> ----------------------------   ----------------------------------
> extent_writepage()
>   writepage_delalloc()
>    blocks 6-10:
>     run_delalloc_compressed() -->
>                                 compress_file_range()
>                                  blocks 6-10 >=3D i_size,
>                                  not compressed
>    block 12:
>     cow_file_range()
>    submit_bitmap =3D 0x1000 (block 12)
>   extent_writepage_io(0, 64K)
>    block 12 >=3D i_size,
>    submitted_io =3D=3D false
>                                 submit_compressed_extents()
>                                  submit_uncompressed_range()
>                                   extent_write_locked_range()
>                                    extent_writepage_io(24K, 20K)
>                                     submit_bitmap =3D 0x7c0 (blocks 6-10=
)
>                                     all blocks >=3D i_size,
>                                     submitted_io =3D=3D false
>    btrfs_folio_set_writeback(0, 64K)
>      wb bitmap 0x0000 -> 0xffff
>      folio writeback flag set
>                                     btrfs_folio_set_writeback(24K, 20K)
>                                       wb bitmap stays 0xffff
>    btrfs_folio_clear_writeback(0, 64K)
>      wb bitmap 0xffff -> 0x0000
>      folio_end_writeback()
>                                     btrfs_folio_clear_writeback(24K, 20K=
)
>                                       wb bitmap already 0x0000
>                                       folio_end_writeback() again (!)
>                                       ^ PG_writeback is set and never
>                                         cleared.
>=20
> With CONFIG_BTRFS_ASSERT=3Dy, an assertion failure shows up:
>=20
>    assertion failed: folio_test_writeback(folio), in fs/btrfs/subpage.c:=
494
>    kernel BUG at fs/btrfs/subpage.c:494!
>    RIP: 0010:btrfs_subpage_clear_writeback.cold+0x20/0x22
>    Call Trace:
>     extent_writepage_io+0x45d/0x480
>     extent_write_locked_range+0x1db/0x380
>     run_delalloc_cow.constprop.0+0x6c/0xd0
>     submit_uncompressed_range+0x82/0x110
>     submit_compressed_extents+0x309/0x500
>     btrfs_work_helper+0x138/0x370
>=20
> This supports that the folio's PG_writeback flag has already been
> cleared when the async compression worker clears writeback on its
> blocks, which matches the scenario above.
>=20
> This has become a real problem with commit 1d2fbb7f1f9e ("btrfs: allow
> compression even if the range is not page aligned") in v6.13 (and under
> CONFIG_BTRFS_EXPERIMENTAL until v6.16) as it allows compression for
> non-page-aligned ranges when the block size is smaller than the folio
> size. Before the commit, all blocks of a folio were written either by
> extent_writepage() or by the compression worker, and no folio had blocks
> owned by different contexts.
>=20
> It has become easier to trigger with commit 59615e2c1f63 ("btrfs:
> reject single block sized compression early") in v7.0 as it made a
> single block delalloc range inside a compressed inode take the
> synchronous path while the rest of the folio still goes through
> compression.
>=20
> To fix this, set and clear writeback only for the blocks in
> bio_ctrl->submit_bitmap. Blocks owned by an asynchronous submission keep
> their writeback bits and the folio writeback ends exactly once when
> the last owner clears its bits.
>=20
> Fixes: 1d2fbb7f1f9e ("btrfs: allow compression even if the range is not =
page aligned")
> CC: stable@vger.kernel.org
> Signed-off-by: Harry Yoo (Meta) <harry@kernel.org>

Reviewed-by: Qu Wenruo <wqu@suse.com>

Thanks for catching this. I had a feeling something would go wrong when=20
a folio contains mixed compression and non-compression write.

But didn't notice this until now.

Thanks,
Qu

> ---
>   fs/btrfs/extent_io.c | 20 ++++++++++++++++----
>   1 file changed, 16 insertions(+), 4 deletions(-)
>=20
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index d92dee95b290..3c1e8ec1e2fc 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -1993,15 +1993,27 @@ static noinline_for_stack int extent_writepage_i=
o(struct btrfs_inode *inode,
>   	 * cleared but PAGECACHE_TAG_DIRTY is not cleared (only cleared
>   	 * by folio_start_writeback() if the folio is not dirty).
>   	 *
> -	 * Here we set writeback and clear for the range. If the full folio
> -	 * is no longer dirty then we clear the PAGECACHE_TAG_DIRTY tag.
> +	 * Here we set and clear writeback for the blocks in submit_bitmap,
> +	 * which clears PAGECACHE_TAG_DIRTY if the folio is no longer dirty.
> +	 * Do not touch other blocks in the range as they may be owned by
> +	 * a different context, e.g. an async compression worker.
>   	 *
>   	 * If we hit any error, the corresponding sector will have its dirty
>   	 * flag cleared and writeback finished, thus no need to handle the er=
ror case.
>   	 */
>   	if (!submitted_io && !found_error) {
> -		btrfs_folio_set_writeback(fs_info, folio, start, len);
> -		btrfs_folio_clear_writeback(fs_info, folio, start, len);
> +		unsigned int start_bit;
> +		unsigned int end_bit;
> +
> +		for_each_set_bitrange(start_bit, end_bit, bio_ctrl->submit_bitmap,
> +				      blocks_per_folio) {
> +			const u64 block_start =3D folio_start +
> +				(start_bit << fs_info->sectorsize_bits);
> +			const u32 block_len =3D (end_bit - start_bit) << fs_info->sectorsize=
_bits;
> +
> +			btrfs_folio_set_writeback(fs_info, folio, block_start, block_len);
> +			btrfs_folio_clear_writeback(fs_info, folio, block_start, block_len);
> +		}
>   	}
>   	return found_error;
>   }
>=20
> ---
> base-commit: d7a35bfad47f033380f6f6d42d186adc1d9fe406
> change-id: 20261204-btrfs-subpage-writeback-fix-3b36f61756a8
>=20
> Best regards,
> --
> Cheers,
> Harry / Hyeonggon

