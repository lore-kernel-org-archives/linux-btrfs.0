Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330225;
	b=YE0+qz0EtmjG1HJHv/Hao0IfAXMbDE8/eVu8AtRoL7Amrm1IQhAHX06DgTHDZAWoL/De
	 U3xL1XHhHFjnXLOynsxpRAmZ4kFSDPiGe3Kw0jgLt9U1Fjg8N7PG3FwqeUJFe7eRMgDbA
	 14lp/Yin5QE+msKm0Kf9eiSez1qud4apfxUVYQoPrJ1OFjbn5Lwku9UYsr4VNsbEBFIvJ
	 QkfaMPejqg1lpuT5/m6Yl6cLkmISZK3YifvBdEATyhBdF6qVdidrtIBikQcEItfhL94Oo
	 F65G8hBtq11fqjsI+BjLpse6GbmffyUTM/DQv2eUhuyer6uW3Pi+/Y11M6ftV8klX7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330225;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=SMPctP3ayug+v5jVEfEXLU2BPl0/Cz13gm3CIa9lB/A=;
	b=i+ewJbiYh7bGGVNK+aMjoxU77hrIgcg6jKihFRYbAqxn5CqmO4tdM98LY+fQdROHmbTu
	 K50eSMkXAMYK5efV2yF/s/JPL13B71c04ZYVjwAtBvvsHRG6zgq8/CeBSRvsYSK4HXMZY
	 nTubWpN6EYszS9S7RtEE6id9xxVEqX84fHOnJ7Xw1mkJutbdj4AlAhQSVKz4wjzTnacoq
	 ILndbVETj9r1eqKAA7z46H9baeyY3f1xxQY5MIl7sgI5IWRLmr1eri7QEXVMmKExEH/gz
	 lOGyxzLB3qKJVg6QNCj4MKDalDcX4thZEDjdI7n/tN4UI208W2KPJ2KjOYYvTFInPQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=XfjbB5jy;
	arc=none smtp.remote-ip=212.227.17.21
Received: from mout.gmx.net (mout.gmx.net [212.227.17.21])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92AA1606A685
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 20:37:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92AA1606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=XfjbB5jy
DKIM2-Signature:  i=1; m=1; t=1796330221;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:m8VQIPZL7pwPRpOSIRpeUvUaBecR
   yScSvFS8JD5Vs3gwfVEHrniI6tjUYt6ByfFqvoRMom6xNH25bFCKghzCXr7/tTUiD2O6xFLf6Iy
   nEikB3sltdPXIgxx+AGXlf028vKCZ7SPeeRyzY4wB63R/6eNu2ICO437SLJwA7NQJXq6GFPS7Ob
   h7tKl7Wyu04nG9CGn8tPgUY3InTpibX+CKs+C8hav8UWDalV9T+BTl87CfuQ0WiLT0ZDmsRmMfZ
   fB2xF10gb/3vEpxX7mscCHWFe4BBL3ik0ubM4XZ7/fWhqnL+KeThPsZYUJqVdCof6/l4two8fJ9
   mNR3Ju0MVcgbCw==;
Message-Instance:  m=1;
 h=sha256:
   7xm3DAW3tKsQY0Amv8pNqCWrM1Olw/SR+uHy1IsFTZc=:
   q2DtHfZ+qyL8WsD+pUSag5r6v2jEnk2v8r8VWq7ZYK8=,
  sha512:
   Xu1vu6vHHewDQjOzzN6fncRTAzvvNDQOvDdnXvqExTxXHFbeRYedZJveyuKf3J8RCWTvQUVxB1l0iXRWvBAbrw==:
   7PUdHKJrAYItwhLVDu6KUiZpsZVnvzhXkDU5HjIdNlaqo3fhP2IzPUGO+jvRxrkoaq8mpUK2QL5lkjtbqUNugA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796330220; x=1796935020; i=quwenruo.btrfs@gmx.com;
	bh=SMPctP3ayug+v5jVEfEXLU2BPl0/Cz13gm3CIa9lB/A=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=XfjbB5jynRiRPNG6hDf1OkzUcJRZ11Vfrdw3iTFCPUuoQG5K0yf3geAH+9/zkvVY
	 QTz95hu9FmEmz5TqWH1aidgP/3hwv6nMHx9uAJBXWzVLvTciYDvOautrzvv4EF4gA
	 wkUzvcvI6Hi8rO0od0eU1OdY7vVj8Z+FDXvGyDlpfXnNv+pH/nVGEeZ0VJNlSLEFk
	 ndsO3GgDcnX7wYSy4m0kX769Fpmi55RT/X9+/UV8+C+GxT3pNdgBcLhJ20AHPru9c
	 /gXH2E9F91tcO2V5ZkUbcOSRVo/LiJWmHB9Zv1bQh1Sf0GBwqeoTWNUdnztE6+Yn+
	 DQVStppyIMm+ged93A==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MXXyJ-1xykbs3tFP-00UbTg; Thu, 03
 Dec 2026 21:37:00 +0100
Message-ID: <c7d0906b-da07-4849-ba78-645a47c0f2ec@gmx.com>
Date: Fri, 4 Dec 2026 07:06:55 +1030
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
Subject: Re: [PATCH v3 3/3] btrfs: re-attach folio private when a released
 folio gets dirtied
To: Brahmajit Das <listout@listout.xyz>, David Sterba <dsterba@suse.com>,
 linux-btrfs@vger.kernel.org
Cc: Chris Mason <mason@kernel.org>, David Hildenbrand <david@kernel.org>,
 Jason Gunthorpe <jgg@nvidia.com>, John Hubbard <jhubbard@nvidia.com>,
 Peter Xu <peterx@redhat.com>, linux-mm@kvack.org,
 linux-kernel@vger.kernel.org, syzkaller-bugs@googlegroups.com,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com,
 Brahmajit Das <bdas@suse.de>
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
 <20261203133059.2193197-1-listout@listout.xyz>
 <20261203133059.2193197-4-listout@listout.xyz>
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
In-Reply-To: <20261203133059.2193197-4-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:naDglbqzStZpqueyjoCTd6b/VRDX8VWgY+lMDld1pVZ/HqW9SN2
 Dx434z4LuB88L/E8xahwQcn1641aGmNSU0fIaBabvSq94a7//sGBNKCJ3+mwEJqvi+LGa7c
 MCwZInACNF6nohOPVAgCF4//PFcvBu+56podfzig1d4uhhMpnvJIeYwS6uZH/0cylmy2w4U
 xiyeChCHfRGbouuHX3ebw==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:LZv4U1k9X0Q=;halhLw1+j3o3kYWwTGSJOrdm4kP
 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
 T2b1QFmtjOUUZ4+



=E5=9C=A8 2026/12/4 00:00, Brahmajit Das =E5=86=99=E9=81=93:
> From: Brahmajit Das <bdas@suse.de>
>=20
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
> file, while the same file is being truncated.
>=20
> A dirty folio of a btrfs data inode is expected to have folio::private,
> but a folio can lose it while it stays in the page cache and is pinned
> by an in-flight O_DIRECT read, e.g.:
>=20
>    truncate_inode_partial_folio()
>      folio_invalidate(folio, offset, length)
>        btrfs_invalidate_folio()
>          btrfs_release_folio()          /* folio is clean */
>            __btrfs_release_folio()
>              clear_folio_extent_mapped()
>      folio_split_or_unmap()
>        folio_split()                    /* fails, the folio is pinned */
>=20
> or from any failed large folio split, as __folio_freeze_split_file()
> calls filemap_release_folio() before folio_ref_freeze().
>=20
> When the read completes, the folio is re-dirtied without notifying the
> fs:
>=20
>    bio_release_pages()
>      folio_mark_dirty()
>        btrfs_data_dirty_folio()
>          filemap_dirty_folio()
>=20
> If the folio is beyond EOF by then, btrfs_data_dirty_folio() does not
> touch any btrfs state, and the next writeback calls folio_invalidate()
> on a folio without private, triggering the above ASSERT() in the
> bs < folio size case.  If the folio straddles EOF,
> btrfs_folio_set_fixup_dirty() dereferences the NULL folio private
> instead.
>=20
> Fix it by re-attaching the folio private in btrfs_data_dirty_folio()
> if it is missing.  ->dirty_folio() may not block, so use GFP_NOWAIT.
> The folio was only released, not invalidated, so it may still be
> uptodate; btrfs_attach_folio_state() now syncs the uptodate bitmap with
> the folio flag for that.
>=20
> If the allocation fails, skip marking the blocks for fixup rather than
> dereferencing a NULL private.  For a folio beyond EOF, attach the
> private in the beyond-EOF branch of extent_writepage(), which can
> sleep, before calling folio_invalidate().  A folio inside EOF is then
> rejected by writeback with -EUCLEAN, which no longer crashes after the
> previous patch.
>=20
> Note: syzbot has no reproducer for this issue.  The fix was only build
> tested, the race has not been reproduced locally.
>=20
> This patch was written with the help of an AI coding assistant (Claude),
> from the syzbot report, console log and review feedback.
>=20
> Reported-by: syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
> Closes: https://syzkaller.appspot.com/bug?extid=3Dd6f123d4060990f0f3ff
> Fixes: 0680cbbf39ca ("btrfs: trigger cow fixup via dirty_folio()")
> Signed-off-by: Brahmajit Das <bdas@suse.de>
> ---
>=20
> Notes:
>      v3:
>      - Split into a series: fix the NULL dereference on the -EUCLEAN pat=
h
>        of extent_writepage() (patch 1), sync the uptodate bitmap in
>        btrfs_attach_folio_state() for all callers (patch 2) (Sashiko AI =
review)
>      - Drop the explicit uptodate bitmap sync from btrfs_data_dirty_foli=
o(),
>        now done by patch 2
>      - v2: https://lore.kernel.org/linux-btrfs/20261202041853.4184717-1-=
listout@listout.xyz/
>     =20
>      v2:
>      - Re-attach the folio private in btrfs_data_dirty_folio() instead o=
f
>        skipping folio_invalidate() for folios without private (Qu)
>      - Attach private only inside the beyond-EOF branch of extent_writep=
age(),
>        leaving the unexpected dirty folio check alone (Qu)
>      - Sync the uptodate bitmap of the new folio state with the folio fl=
ag
>      - Explain where the folio private is dropped in the changelog
>      - Cc GUP maintainers for the GUP part of the reasoning (Qu)
>      - v1: https://lore.kernel.org/linux-btrfs/20261130182637.468143-1-l=
istout@listout.xyz/
>=20
>   fs/btrfs/extent_io.c | 24 +++++++++++++++++++++---
>   fs/btrfs/extent_io.h |  1 +
>   fs/btrfs/inode.c     | 16 +++++++++++++++-
>   fs/btrfs/subpage.c   |  5 +++--
>   fs/btrfs/subpage.h   |  3 ++-
>   5 files changed, 42 insertions(+), 7 deletions(-)
>=20
> diff --git a/fs/btrfs/extent_io.c b/fs/btrfs/extent_io.c
> index 9dded5c670de..e2a6a4bf7f4b 100644
> --- a/fs/btrfs/extent_io.c
> +++ b/fs/btrfs/extent_io.c
> @@ -923,11 +923,12 @@ static int attach_extent_buffer_folio(struct exten=
t_buffer *eb,
>   		folio_attach_private(folio, prealloc);
>   	else
>   		/* Do new allocation to attach subpage */
> -		ret =3D btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_METADA=
TA);
> +		ret =3D btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_METADA=
TA,
> +					       GFP_NOFS);
>   	return ret;
>   }
>  =20
> -int set_folio_extent_mapped(struct folio *folio)
> +int set_folio_extent_mapped_gfp(struct folio *folio, gfp_t gfp)
>   {
>   	struct btrfs_fs_info *fs_info;
>  =20
> @@ -939,12 +940,18 @@ int set_folio_extent_mapped(struct folio *folio)
>   	fs_info =3D folio_to_fs_info(folio);
>  =20
>   	if (btrfs_is_subpage(fs_info, folio))
> -		return btrfs_attach_folio_state(fs_info, folio, BTRFS_SUBPAGE_DATA);
> +		return btrfs_attach_folio_state(fs_info, folio,
> +						BTRFS_SUBPAGE_DATA, gfp);
>  =20
>   	folio_attach_private(folio, (void *)EXTENT_FOLIO_PRIVATE);
>   	return 0;
>   }
>  =20
> +int set_folio_extent_mapped(struct folio *folio)
> +{
> +	return set_folio_extent_mapped_gfp(folio, GFP_NOFS);
> +}
> +
>   void clear_folio_extent_mapped(struct folio *folio)
>   {
>   	struct btrfs_fs_info *fs_info;
> @@ -2046,6 +2053,17 @@ static int extent_writepage(struct folio *folio, =
struct btrfs_bio_ctrl *bio_ctrl
>   	pg_offset =3D offset_in_folio(folio, i_size);
>   	if (folio->index > end_index ||
>   	   (folio->index =3D=3D end_index && !pg_offset)) {
> +		/*
> +		 * btrfs_invalidate_folio() requires folio::private for the
> +		 * bs < folio size case.  A folio can still get here without
> +		 * it, if btrfs_data_dirty_folio() failed its GFP_NOWAIT
> +		 * allocation.  We can sleep here, so attach it now.
> +		 */
> +		ret =3D set_folio_extent_mapped(folio);
> +		if (unlikely(ret < 0)) {
> +			folio_unlock(folio);
> +			return ret;
> +		}
>   		folio_invalidate(folio, 0, folio_size(folio));
>   		folio_unlock(folio);
>   		return 0;
> diff --git a/fs/btrfs/extent_io.h b/fs/btrfs/extent_io.h
> index c55b37cb24b7..1da7606efaad 100644
> --- a/fs/btrfs/extent_io.h
> +++ b/fs/btrfs/extent_io.h
> @@ -285,6 +285,7 @@ int btrfs_writepages(struct address_space *mapping, =
struct writeback_control *wb
>   int btree_writepages(struct address_space *mapping, struct writeback_c=
ontrol *wbc);
>   void btrfs_btree_wait_writeback_range(struct btrfs_fs_info *fs_info, u=
64 start, u64 end);
>   void btrfs_readahead(struct readahead_control *rac);
> +int set_folio_extent_mapped_gfp(struct folio *folio, gfp_t gfp);
>   int set_folio_extent_mapped(struct folio *folio);
>   void clear_folio_extent_mapped(struct folio *folio);
>  =20
> diff --git a/fs/btrfs/inode.c b/fs/btrfs/inode.c
> index 95c9530554d0..a8fdd1b834f2 100644
> --- a/fs/btrfs/inode.c
> +++ b/fs/btrfs/inode.c
> @@ -10739,7 +10739,21 @@ static bool btrfs_data_dirty_folio(struct addre=
ss_space *mapping,
>   				    round_up(i_size_read(&inode->vfs_inode),
>   					     fs_info->sectorsize));
>  =20
> -	if (range_end > page_start)
> +	/*
> +	 * The folio may have lost its private while it stayed in the page
> +	 * cache, e.g. btrfs_release_folio() from a partial invalidation or
> +	 * from a failed large folio split, while it was pinned by GUP.  When
> +	 * the pin is released, the folio is dirtied through here, so
> +	 * re-attach the private, as every dirty folio is expected to have it.
> +	 *
> +	 * We may not block here, thus GFP_NOWAIT.  If that fails, the blocks
> +	 * can't be marked for fixup.  Writeback attaches the private later
> +	 * for folios beyond EOF, and rejects folios inside EOF with -EUCLEAN.
> +	 */
> +	if (unlikely(!folio_test_private(folio)))
> +		set_folio_extent_mapped_gfp(folio, GFP_NOWAIT | __GFP_NOWARN);

Can you explain why iomap can go NOFAIL but why we can not here?

I don't think this is any different from your previous atttempt, which=20
can still fail.

And I think the iomap solution is more reliable than this one.

> +
> +	if (range_end > page_start && folio_test_private(folio))
>   		btrfs_folio_set_fixup_dirty(fs_info, folio, page_start,
>   					    range_end - page_start);
>   	return filemap_dirty_folio(mapping, folio);
> diff --git a/fs/btrfs/subpage.c b/fs/btrfs/subpage.c
> index 97d4824ae623..3b86c37af5aa 100644
> --- a/fs/btrfs/subpage.c
> +++ b/fs/btrfs/subpage.c
> @@ -36,7 +36,8 @@
>    */
>  =20
>   int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
> -			     struct folio *folio, enum btrfs_folio_type type)
> +			     struct folio *folio, enum btrfs_folio_type type,
> +			     gfp_t gfp)
>   {
>   	struct btrfs_folio_state *bfs;
>  =20
> @@ -59,7 +60,7 @@ int btrfs_attach_folio_state(const struct btrfs_fs_inf=
o *fs_info,
>   	if (type =3D=3D BTRFS_SUBPAGE_DATA && !btrfs_is_subpage(fs_info, foli=
o))
>   		return 0;
>  =20
> -	bfs =3D btrfs_alloc_folio_state(fs_info, folio_size(folio), type, GFP_=
NOFS);
> +	bfs =3D btrfs_alloc_folio_state(fs_info, folio_size(folio), type, gfp)=
;
>   	if (IS_ERR(bfs))
>   		return PTR_ERR(bfs);
>  =20
> diff --git a/fs/btrfs/subpage.h b/fs/btrfs/subpage.h
> index 9b106a73d682..83e758af4e4e 100644
> --- a/fs/btrfs/subpage.h
> +++ b/fs/btrfs/subpage.h
> @@ -104,7 +104,8 @@ static inline bool btrfs_is_subpage(const struct btr=
fs_fs_info *fs_info,
>   }
>  =20
>   int btrfs_attach_folio_state(const struct btrfs_fs_info *fs_info,
> -			     struct folio *folio, enum btrfs_folio_type type);
> +			     struct folio *folio, enum btrfs_folio_type type,
> +			     gfp_t gfp);
>   void btrfs_detach_folio_state(const struct btrfs_fs_info *fs_info, str=
uct folio *folio,
>   			      enum btrfs_folio_type type);
>  =20

