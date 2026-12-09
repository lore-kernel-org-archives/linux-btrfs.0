Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796850351;
	b=o9pJFEzaCMBqAy0Yx8qfd2hnXue9y4lo2ZF4epILLc/e6+vCO2SX0S4CgfwuORHKumGs
	 Rtu3/1oaxr+elghkgTlva5ix/WoSWE3dHbtVrGlwtHhS3swKy+prAkpB/Z/RwJ3OegPDm
	 0ANJMjCVhRMevUqJ62kLH2vkMwMg82V145k/Jpfqddnnb0N9orDtMmCfA9850xmm8dZdH
	 xMmGs93gXSqNbUjbBJa7z8gRGAuScMOCqN9MaXWi9K2IILTrhO4OAmi3yM65F5KwXY0zJ
	 83a913cYnifkGI4ejxTG2u7hIL1+w5EGXqaKgyJvKTr6cO5V0FgprHkaDfDOmDvYXqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796850351;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=64onI1aubwdQ2OkbSWgOCPYltbYU0RCXdoCEylz71O8=;
	b=shb1zTyl8JCRi1+v1jBl3oqGsHb+8xa8MizFofZZOQib1o5AciuNk3kNsOKWDEeMZZUx
	 OPeVe9JBnLqAfPKbtUWT2B7ger+pnUhJ4DUjR0ifFoL+Q+EI/RwKSMs31mEmFCOSpC1VQ
	 sv2XvG6V9NCslBFeZ09UfbjJ1Lqvkpkfyz2VzX2vXJsK0xrvHFSr/FowECJI3q2ZGy4q1
	 0IFvFh3rmdIFyM76jBD99IXye2UlnHCZdYJ1SVrDgS2ZuKkHRzMR4NQHjuOonyMTU1SW3
	 CY0vw3AEHe20MO4Vdila7Ap37bb7UuOqT1afbIB+/6/RhTl3xvmCdyvtz14vDy//obw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=UT8ZU4o3;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 18C0A606A32D
	for <linux-btrfs@vger.kernel.org>; Wed,  9 Dec 2026 21:05:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 18C0A606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=UT8ZU4o3
DKIM2-Signature:  i=1; m=1; t=1796850347;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:imVUtDFmHO5bQhQ4ov2mqKgksaMK
   T8iZv15PWqsEzJG+ASsY7Pt2OYClEw08TRxvqLLra1AlKur0ScZbaUQKThX5u4U8JAHd1j/fhSq
   dD1suVIT3UA6fM78zw0IsV91sWPpqgMpTPkoMP92iJHJSgXPIZ2dRlvYSQB1znMqhoi8nKNOLBr
   t9IwDfqVDQDyrRfLBMjLZ2wcoarIXTY/M5NFCPE7LFuObd0zE4LbaQcMuKO7GJoKUi0Un3YbNFu
   IeZ3N1o+L58/glWGXSirllzFsR4r8ju3kRaAe2Fhg3n6ZPSi1s0pt7z1j+LX8Kuer4Kq4tlnwiC
   3D68a3YDqsl6rQ==;
Message-Instance:  m=1;
 h=sha256:
   7JPVCJuqMZZecN2dS45q8rmY+N/uOb20T75/TG8Bb/g=:
   pM51cMayq4byQ4BB2Vfsjkn85t+izXivg3X+PAx72U8=,
  sha512:
   1rmbWCb60+kAyMk18oJSu64uQibaZLJt+EaO+7LNMvcPSk1Q5lOCzwFzOsoYkxF9c/0a9XKdmQil2CtOgFVqhQ==:
   FDzZFX26BFVaPp4rCl7zOQWOqWdbqO43jr8EeDl7jaJOLzGc9N+TDlF458bSDY/N83SjRO4OJFUKEUFjLkZCZw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796850347; x=1797455147; i=quwenruo.btrfs@gmx.com;
	bh=64onI1aubwdQ2OkbSWgOCPYltbYU0RCXdoCEylz71O8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=UT8ZU4o3GHFKFwacIDMFnAOsiOSheLeK9Cg/OkBkCvOIFBxxPs1RebrrRP9wZi5p
	 AhK7LvVRF8CohyA3yHRknOcSFtzO3FLzJIS1eTcZ0XdbKTSeWyMA0fdWltwGGwX6B
	 9hVhiDHStAxhJ8vmAVtG6dSFLuy2MrcVFxFIVGe28wuMXlLel0Yy0MctNdkA/lzJl
	 roboX8hGCo+ds8O77TMFRLTzFiI5Uwm7qv5+sWQuhgsHO3zFwKjYfhg9RE5eB5q48
	 2Ef9R4OXa8Y3LzpWKF298anNdj9paLjB0qB7WwVNGjNhP8Fnbcj3eM+E4+gTKH9Y3
	 HJhDudcSFCDTOBumLQ==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx105
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MWRRT-1xvSq003pL-00RPhY; Wed, 09
 Dec 2026 22:05:47 +0100
Message-ID: <bf15f6b8-b0c5-4e24-901b-4ac82da02596@gmx.com>
Date: Thu, 10 Dec 2026 07:35:44 +1030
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
Subject: Re: [PATCH v2] btrfs: fix stale PAGECACHE_TAG_DIRTY on folios
 straddling i_size
To: fdmanana@kernel.org, linux-btrfs@vger.kernel.org
References: <edd526b28cb923f36a076d732c79c3be643b2d15.1796844113.git.fdmanana@suse.com>
 <f1279d3c6448c76c7905420cf15b24eac4e44af1.1796847199.git.fdmanana@suse.com>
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
In-Reply-To: <f1279d3c6448c76c7905420cf15b24eac4e44af1.1796847199.git.fdmanana@suse.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:A4Dia5bpGD5eMXUhjgDAYjpaz6riQm6CTTPjsfm1NnXEKP1PjxI
 TEBlgAvDdcNgMypz5yBcPM1NZiUQv+ANBBAZqekEbqfqIsFxUjw8TfpMWYfxF9C1MkMrJel
 jLnkmXcHvWZXicp8+/LEhR0G/AKZFOGuBPhYvQxFOrIyqH3/L+Al9xwt3wcu7x1VN5tlnhR
 smH060SATiWU6NQ+c26UQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:tLqq4FlGb+o=;eVKpViZ5c4jMcx7bLM9W0y7ijj4
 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
 abTA8h6Ie1swPsdk4MZU8R5YYOaewQh4BA/bA==



=E5=9C=A8 2026/12/10 06:44, fdmanana@kernel.org =E5=86=99=E9=81=93:
> From: Filipe Manana <fdmanana@suse.com>
>=20
> When extent_writepage_io() writes back a subpage or large folio that
> straddles i_size, sectors before i_size are submitted with
> submit_write_sector(). That clears their dirty bits and calls
> btrfs_folio_set_writeback(), which leaves PAGECACHE_TAG_DIRTY (and
> PAGECACHE_TAG_TOWRITE) set in the xarray because the beyond EOF sectors
> in the same folio are still dirty.
>=20
> When the loop reaches those beyond EOF sectors, it only calls
> btrfs_folio_clear_dirty(). Since "submitted_io" is already true (or
> "found_error" is set if an earlier sector failed), the trailing
> btrfs_folio_set_writeback() / btrfs_folio_clear_writeback() fallback is
> skipped:
>=20
>      if (!submitted_io && !found_error) {
>          btrfs_folio_set_writeback(fs_info, folio, start, len);
>          btrfs_folio_clear_writeback(fs_info, folio, start, len);
>      }
>      return found_error;
>=20
> That leaves a clean folio tagged dirty in the page cache xarray.
>=20
> Fix this by doing the set/clear writeback on the last beyond EOF sector
> when the folio is no longer dirty so that PAGECACHE_TAG_DIRTY and
> PAGECACHE_TAG_TOWRITE are cleared from the xarray. Doing this once on a
> single skipped sector avoids per sector writeback cycles (and inflated
> writeout accounting) while leaving any in flight bios on earlier sectors
> untouched.
>=20
> Link: https://sashiko.dev/#/bug/linux-ad6f1458-05da-4397-9757-a54262aaf8=
b3
> Fixes: 095be159f3eb ("btrfs: unify folio dirty flag clearing")
> Fixes: 9b73625a4f24 ("btrfs: fix a regression where PAGECACHE_TAG_DIRTY =
is never cleared")
> Signed-off-by: Filipe Manana <fdmanana@suse.com>

Reviewed-by: Qu Wenruo <wqu@suse.com>

> ---
>=20
> V2: Address Sashiko's review. Add Fixes tags and avoid doing the
>      set/clear writeback for every sector beyond EOF to avoid the
>      overhead (taking locks, inflating writeout accounting, distorting
>      dirty throttling, etc).

To be honest, I think the v1 version is a little easier to read than=20
this v2.

The cost isn't that high (2M folio has 512 sectors at max), and compared=
=20
to submitting IO, the per-block clearing should be blazing fast.

Sometimes I begin to think Sashiko's performance related review is not=20
really that good, and overstating the impact.

Thanks,
Qu

>=20
>   fs/btrfs/extent_io.c | 32 +++++++++++++++-----------------
>   1 file changed, 15 insertions(+), 17 deletions(-)
>=20
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index 38fc842e5975..47b7d80b880e 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -1915,13 +1915,14 @@ static noinline_for_stack int extent_writepage_i=
o(struct btrfs_inode *inode,
>   						  loff_t i_size)
>   {
>   	struct btrfs_fs_info *fs_info =3D inode->root->fs_info;
> -	bool submitted_io =3D false;
>   	int found_error =3D 0;
> +	const u32 sectorsize =3D fs_info->sectorsize;
>   	const u64 end =3D start + len;
>   	const u64 folio_start =3D folio_pos(folio);
>   	const u64 folio_end =3D folio_start + folio_size(folio);
>   	const unsigned int blocks_per_folio =3D btrfs_blocks_per_folio(fs_inf=
o, folio);
>   	u64 cur;
> +	u64 last_skipped =3D U64_MAX;
>   	int bit;
>   	int ret =3D 0;
>  =20
> @@ -1955,7 +1956,7 @@ static noinline_for_stack int extent_writepage_io(=
struct btrfs_inode *inode,
>   			struct btrfs_ordered_extent *ordered;
>  =20
>   			ordered =3D btrfs_lookup_first_ordered_range(inode, cur,
> -								   fs_info->sectorsize);
> +								   sectorsize);
>   			/*
>   			 * We have just run delalloc before getting here, so
>   			 * there must be an ordered extent.
> @@ -1965,7 +1966,7 @@ static noinline_for_stack int extent_writepage_io(=
struct btrfs_inode *inode,
>   							    cur - ordered->file_offset);
>   			btrfs_put_ordered_extent(ordered);
>  =20
> -			btrfs_mark_ordered_io_finished(inode, cur, fs_info->sectorsize, true=
);
> +			btrfs_mark_ordered_io_finished(inode, cur, sectorsize, true);
>   			/*
>   			 * This range is beyond i_size, thus we don't need to
>   			 * bother writing back.
> @@ -1974,7 +1975,8 @@ static noinline_for_stack int extent_writepage_io(=
struct btrfs_inode *inode,
>   			 * writeback the sectors with subpage dirty bits,
>   			 * causing writeback without ordered extent.
>   			 */
> -			btrfs_folio_clear_dirty(fs_info, folio, cur, fs_info->sectorsize);
> +			btrfs_folio_clear_dirty(fs_info, folio, cur, sectorsize);
> +			last_skipped =3D cur;
>   			continue;
>   		}
>   		ret =3D submit_write_sector(inode, folio, cur, bio_ctrl, i_size);
> @@ -1983,23 +1985,19 @@ static noinline_for_stack int extent_writepage_i=
o(struct btrfs_inode *inode,
>   				found_error =3D ret;
>   			continue;
>   		}
> -		submitted_io =3D true;
>   	}
>  =20
>   	/*
> -	 * If we didn't submitted any sector (>=3D i_size), folio dirty get
> -	 * cleared but PAGECACHE_TAG_DIRTY is not cleared (only cleared
> -	 * by folio_start_writeback() if the folio is not dirty).
> -	 *
> -	 * Here we set writeback and clear for the range. If the full folio
> -	 * is no longer dirty then we clear the PAGECACHE_TAG_DIRTY tag.
> -	 *
> -	 * If we hit any error, the corresponding sector will have its dirty
> -	 * flag cleared and writeback finished, thus no need to handle the err=
or case.
> +	 * If we skipped any beyond EOF sectors and the folio is now completel=
y
> +	 * clean, do a single set/clear writeback on the last skipped sector s=
o
> +	 * PAGECACHE_TAG_DIRTY and PAGECACHE_TAG_TOWRITE are cleared from the
> +	 * xarray. Doing this once on a single skipped sector avoids per secto=
r
> +	 * writeback cycles (and inflated writeout accounting) while leaving a=
ny
> +	 * in flight bios on earlier sectors untouched.
>   	 */
> -	if (!submitted_io && !found_error) {
> -		btrfs_folio_set_writeback(fs_info, folio, start, len);
> -		btrfs_folio_clear_writeback(fs_info, folio, start, len);
> +	if (last_skipped !=3D U64_MAX && !folio_test_dirty(folio)) {
> +		btrfs_folio_set_writeback(fs_info, folio, last_skipped, sectorsize);
> +		btrfs_folio_clear_writeback(fs_info, folio, last_skipped, sectorsize)=
;
>   	}
>   	return found_error;
>   }

