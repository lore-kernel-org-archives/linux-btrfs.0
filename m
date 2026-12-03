Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330217;
	b=eTwVqgYPWBhe5e+nq57ThVYmOKPpXtJ/ULUC5hJ/N0TgcJ6plKSAivbRvTMkYluy9d21
	 TQCVhmkxl+Qs1aBxd2y3/AGRLVMv4Yw9Ce6Gs+NPQe2PW6/5IztFIja78B8glt7Hf0YTT
	 vKpwdGSvCmaFteaC/kg45PqNHnZttvrsfZZDNmakgLoiNZfXYRMLpomrjMHlQxcXGuBM/
	 EJUqvTjzhX0i2oLU3y7HPO8O6ZMalecOYyfPFJkymRHIyxdZOR+Mb4EZahRWQko7FSLTf
	 sLaBsP5snmXPvCJXEWgtzW4jv3iYvgrLl6AFYraNx2X0R8hKjhHlr3ZMbfHGZiWE9CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330217;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=jGPB/B3/9fve1WXgvUe/QGN15UjTVepAZJ0qHxGggxc=;
	b=a9YQA/ImbRtO02t45TjpenHRYNpxbr1WATT4VeZ5auZoTyCKcGmrGXLllr73X8PY+2Rj
	 1Sy+pAERVLhvfnUJ6OWfBfcVbyQLan0lne/lrRxG8kH55EWthjDt+8kCBbsnyQg54w9UH
	 7yeOqQV+K4zQDBfj7joDr1dDHYxocHUzV8TVL/1uH9T5U1Ze1eyCVssv9ObuCUtT3aRlM
	 MVpN2gXxouEAdZDgNm6xqMk/LbXjcqCwUNfxxnbDcwMBisIMGKmK8x2VUdx6zy3V5dlg+
	 01RWcf/AIEN26/gYkvnmdJO8d6UuCyyTEhxpINdIaXIqQZXWD3kmTuWSI4ptaaXZJEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=VGQcnWNP;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1728606A334
	for <linux-btrfs@vger.kernel.org>; Thu,  3 Dec 2026 20:36:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1728606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=VGQcnWNP
DKIM2-Signature:  i=1; m=1; t=1796330214;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:ab+vAHFknFliEUi7FLDxdKwmAf0S
   PZd0s6EDA0N6BhHyZYugA+XcvmsBzbsLs5ILo5CQRGWIN62njKKKXmb4rJhMzpNRNVePNei+1lL
   Ak7r9jzmlw48SMYlrWEzIukNcNy4o4Q+pP5LsEpWKQKaPGH3hbb8omY/o73PVgoSL2/p+7nHnfv
   zQuVG7vd4oVzdFQycL02E/cHUjf7gOeXD/7LpK3vJY0AMoMLY9oJsMGN8OaRl84aibLvivF0D+i
   XYh301jEH+e9SRF4EHxo+PqcKywHlf8U8tkjKa9m0jl3XU7bE96wJOSxqeEaF55FLlxK2m0Hede
   lSIFc2Wum0/g8Q==;
Message-Instance:  m=1;
 h=sha256:
   EHiMqYkXlrJa+7qnikygyQYlUCnydp5MvDVONjS9fDw=:
   HUfBjLZ+XN2Ebgte/D0bAYpNMnptoox/YXQH7vGr+Ic=,
  sha512:
   Uq1u20r29v0iuQkYoOGIQvGOokgujmhKVbSNr+jt8wd+1cLLLzNGxlkGnWr6LQw/FNIZw+jpoJ45xpbueFqBUA==:
   c8+VyqUYxCH7azLu+EMeEHVI37srT3ZNnMCaJOpBnnfymSa7VLkDGy7tA2ycmCcpSacXV/l+biQc/QawKfjQBA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796330214; x=1796935014; i=quwenruo.btrfs@gmx.com;
	bh=jGPB/B3/9fve1WXgvUe/QGN15UjTVepAZJ0qHxGggxc=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=VGQcnWNPS4377UvWvP/6CwJEXArVLgOXOSRBrp72i551PD+abIn8AusUOQE+CVnX
	 zxCND9pcPtU25LlBRxow4EfLW/Klq//vBNMwoBlcffQyURoRzPsU6lyFCys3Cm3uL
	 cY4hA5fuN2EQtKk1rutXBXbX5QuG4V6oBw79o2cG0ocji2nIt+19Fbfq3QZP07GhE
	 ApjsQF3MECbHaqJlgsgZuYJAbwHnvM/3tRCFJwx5M/1qCLgp+Z+/c7xiDbbmsoc4P
	 lnmr4ZnZbWL9/e6N94FEMHRhKfDlKufNhWqGzhNhJx2ccKvFP5DJsc4S2J7c2xfdo
	 pMEZOdL6WtaRmKJEag==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MLR1f-1xr1Nd06k7-00Mx2m; Thu, 03
 Dec 2026 21:36:54 +0100
Message-ID: <2987f347-767b-43df-b114-b3ee1284a568@gmx.com>
Date: Fri, 4 Dec 2026 07:06:46 +1030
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
Subject: Re: [PATCH v3 2/3] btrfs: sync the uptodate bitmap when attaching a
 data folio state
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
 <20261203133059.2193197-3-listout@listout.xyz>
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
In-Reply-To: <20261203133059.2193197-3-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:FTxjBDEhMfX+YDq6o+2Mx525T+6k+kft234Zxeu6q8b/3B95XsT
 LHw8gUk7jyLoQI82i7xAqTCTDWpPteal1yzxZhpmL4GDeOZzJbqfeS5W73L5qhbm7AuMMlo
 Bni6J1uApDXbBC/WCBC0jVQZlQ0WLGPySpfakqYzF/LjvZWbEf5w/Ae41C4Mqcd6Mcmg3O5
 9CMo9ucIp75u/K4yOn9UA==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:yw21JsxwNP0=;vjKEFLJ+Vm6FuMvJmUrUQFD3p0b
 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
 GTyMU7QaEdvstjJ0Dx6eLAE0



=E5=9C=A8 2026/12/4 00:00, Brahmajit Das =E5=86=99=E9=81=93:
> From: Brahmajit Das <bdas@suse.de>
>=20
> A data folio can lose its private while it stays in the page cache, e.g.
> btrfs_release_folio() from a partial invalidation, or from a large folio
> split that then fails.  Such a folio was only released, not invalidated,
> so it can still be uptodate.
>=20
> When something calls set_folio_extent_mapped() on it again, such as
> prepare_one_folio(), btrfs_page_mkwrite() or btrfs_truncate_block(), a
> new btrfs_folio_state is attached with empty bitmaps, while PG_uptodate
> is still set on the folio.  Those callers see an uptodate folio, skip
> reading it, and only update the uptodate bits of their own range.  The
> other blocks are left marked not uptodate in the subpage bitmap.
>=20
> That can trip the ASSERT() in can_skip_one_ordered_range(), which
> expects the whole range up to the ordered extent end or folio end to be
> uptodate if its first block is.
>=20
> Fix it by setting the uptodate bitmap in btrfs_attach_folio_state() if
> the data folio is uptodate.  On the read path, private is attached
> before the folio is uptodate, so nothing changes there.
>=20
> Note: this was only build tested.
>=20
> This patch was written with the help of an AI coding assistant (Claude),
> following a review comment from Sashiko AI review.
>=20
> Signed-off-by: Brahmajit Das <bdas@suse.de>
> ---
>   fs/btrfs/subpage.c | 13 +++++++++++++
>   1 file changed, 13 insertions(+)
>=20
> diff --git a/fs/btrfs/subpage.c b/fs/btrfs/subpage.c
> index ebf18efe1ea3..97d4824ae623 100644
> --- a/fs/btrfs/subpage.c
> +++ b/fs/btrfs/subpage.c
> @@ -63,6 +63,19 @@ int btrfs_attach_folio_state(const struct btrfs_fs_in=
fo *fs_info,
>   	if (IS_ERR(bfs))
>   		return PTR_ERR(bfs);
>  =20
> +	/*
> +	 * A data folio can lose its private while staying uptodate in the
> +	 * page cache, e.g. btrfs_release_folio() on a folio that then fails
> +	 * to be removed or split.  The new state starts with empty bitmaps,
> +	 * so sync the uptodate bitmap with the folio flag, or the blocks not
> +	 * touched by the caller would be considered not uptodate.
> +	 */
> +	if (type =3D=3D BTRFS_SUBPAGE_DATA && folio_test_uptodate(folio)) {
> +		const unsigned int bpf =3D btrfs_blocks_per_folio(fs_info, folio);
> +
> +		bitmap_set(bfs->bitmaps, bpf * btrfs_bitmap_nr_uptodate, bpf);
> +	}

There is really only one call site requiring this.

Please do it in the btrfs_data_dirty_folio() call site.

> +
>   	folio_attach_private(folio, bfs);
>   	return 0;
>   }

