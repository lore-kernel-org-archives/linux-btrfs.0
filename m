Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797757990;
	b=XW0cmOn0rAtvT1h7pHKyiUuvX8hQ6Q2pNqLmK2AK0PS+VMp/Vn9xZG2jpuUaHX4Am1Ak
	 SJWKKNl3fVIW5yWHUwL1SsJlh27TuLNcjM0RmqcwGKyfKHKWj/2Fagllaaq46h/Ux2R/9
	 2YgMVgg3UY8AfeN/Zf5iKU9BkAAv1SocnoF4zNYybzR+tohEiNdpgrPsktgbLaqGrYmED
	 EPUeS+a6HWNCcl47yUdXPJt2jrWbxY4718pHHbd7sK8r4MFvw42br5FtNjJVtLQljOiaQ
	 GboJ69CBKBR49jesIhK+T4dvQwEtrdJbdHMlt9DJOFci3I9RYRoV47mQh27sLjZMaAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757990;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=ycj94/f6FuSIVZwVXvtnVSONWr8HphgSm7N/6dNv4mU=;
	b=0urcK9N3iMbwhn7pptgBedPZZmTGdpvoByLDtoa181+feY2JU66b8hlsD1MVWj1dbd9h
	 FKm9Tf1ICpd1IqwjTlO3Cgn+zdlpAtWpBpe479wflBCCGkqo/FG37VhFjViEEB2alMsvk
	 fcHuVPUf6srn4+qe4ZKMJuEM7OrhBecXXnOz+HYLTUB2UQ5zGes4ubG7AIsAljy4Bngrr
	 3QGsYxBkRbxhK6sR/GqnvLMrL3y2H3W9ksa4WzGEwnbzGruJWA6bT87aQiF0N77LNg9qn
	 Q0dXagDQR4oGUjGPa+TVgcGxgoaB3mi+E43RZxzP+ygb4ymFOdiTgMQrRN0t+jNp5Pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=ELb0VQBn;
	arc=none smtp.remote-ip=212.227.15.15
Received: from mout.gmx.net (mout.gmx.net [212.227.15.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 800A7606A31A
	for <linux-btrfs@vger.kernel.org>; Sun, 20 Dec 2026 09:13:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 800A7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=ELb0VQBn
DKIM2-Signature:  i=1; m=1; t=1797757987;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:nw95jBxO2TIkYqlvIAy+MHT8ONZ4
   Luo3W+ktUstXYPAgLRY8p72RmHfK+zrc31CCcyP+LJVn8PmEAXuNCx1F7eiy19pBycdBC0hfmS6
   5pW1XGwBos4EmxECVHFgtsYsk7TWS4DeowJP9+uRaAk/yYUP2RjKZMrxjChi9vRbJAnznkMUZM0
   /V+vFKgi6HP/no3CW9FFkWMJpN9L8S/2u3HV63L6HitqVhtkXDfjqMC4OoQpQiBp+cJq5Sg1Tp0
   xdfcv+TCQgXW0nkxwG9AP9ne25aOXoGEBvpcgA9Un5Y9rjMWxzKSMRvDOTUJdM2NplcQdPMnIso
   8qX+0gm2ZSc5kg==;
Message-Instance:  m=1;
 h=sha256:
   dVGS31C7a2x32hviwbLITxtMxUrtRsVpM42OnuInT+U=:
   mOFJX81RQZcbP773YQEwzfI5yPx87+1AoUWYA93V6ug=,
  sha512:
   yUdByMdrQPd/dbDkvixqYFLsYt/RhUtDhE2b65XQ/4NIREyn1hHPtMV+w/NrVQoOXH5rta2rS0B0PwYI7f4hkQ==:
   2igqizrbuQZV6sb0cY8nrBJFF4krQh8CsDpRc7z6KcnFx6SspIOThAaolS/Rrwnmb2POT6vwjkdfrBM26DcszQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1797757986; x=1798362786; i=quwenruo.btrfs@gmx.com;
	bh=ycj94/f6FuSIVZwVXvtnVSONWr8HphgSm7N/6dNv4mU=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ELb0VQBn92lVJRBrKaAkswUOTA0rEPxsPiSnSm64do4qT4WgxRi3MUqm9+ch+Nzo
	 b/YBvWHtcZehIY8Poq7tr8KveIwfgwu+n/JimfS3i70jJlIXncENjXHihtnX7MUI+
	 /roGFJq6ZHRUtOptsjliflChoTxlo/AE97WPPTz+CNfz9DcgtgeHcHfEvn0rweDMl
	 teMB0YXxRrS1WTNVUaIMm40AqXY87z0qq8ALZFt+7NklFvRsrau0wijlT7J5AxjA+
	 9nLC9/mKAPw2O3AjoVYiJ8qJdzpiQKPjhDAK7Nt5Ymm84DdrHAs/4qmX2LwOtpv06
	 HjYeeZ9gjGSCGcLDeA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1Mv31W-1yVw9a1AEy-00tqaB; Sun, 20
 Dec 2026 10:13:06 +0100
Message-ID: <f22fded0-113d-40d1-964e-842cb196f866@gmx.com>
Date: Sun, 20 Dec 2026 19:43:03 +1030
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
Subject: Re: [PATCH 3/4] btrfs: defrag: skip readahead until the first page
 cache gap
To: peder.bergan@gmail.com, David Sterba <dsterba@suse.com>
Cc: Chris Mason <mason@kernel.org>, linux-btrfs@vger.kernel.org
References: <20261220-perf-btrfs-defrag-series-v1-0-bfb7b5e7c95e@gmail.com>
 <20261220-perf-btrfs-defrag-series-v1-3-bfb7b5e7c95e@gmail.com>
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
In-Reply-To: <20261220-perf-btrfs-defrag-series-v1-3-bfb7b5e7c95e@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:Ei4UubRIDrGsFZu2VW5z/8wa95yLtYE5yY/RZy0tCSs/Pe0SENI
 dzvC3wQStLBQvSVMIlDIc3UTkVwPjbotM9h65Z9LHXUMzTilNGDDxggXDcmWnaiOlukupgz
 +qB7gqEgaQerOQ1K9eP15KuM4n/xLRuMV1AE2RV8zl/BK+aK5ZQof5c1VUYGeq9FtTpFLGb
 CSD/TlCVEHrRMgwQ9jEkQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Ivg/wrywTGM=;kdcuiG0UcclphbXyUAoaN0OAyOK
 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
 UfbPY8a4SagrWVw



=E5=9C=A8 2026/12/20 18:55, Peder Bergan via B4 Relay =E5=86=99=E9=81=93:
> From: Peder Bergan <peder.bergan@gmail.com>
>=20
> Defrag requests readahead for every target. When the file is cached
> we repeatedly walk the same folios because the readahead window can
> be much larger than the 256 KiB cluster.
>=20
> Check the target and one page beyond it for a gap in the page cache
> before starting readahead. Probe each page index independently so
> that an unaligned target can start or end inside a large folio.
> Only test for presence. We still verify the folios when preparing
> the range.
>=20
> After the first gap, keep issuing readahead for every target. A
> cached target may be the result of earlier readahead, and advancing
> the window here lets us read ahead while processing that target.
> Keep this decision local to the defrag call. Leave autodefrag alone
> as it can process a single stream in several batches.
>=20
> Signed-off-by: Peder Bergan <peder.bergan@gmail.com>
> ---
>   fs/btrfs/defrag.c | 59 +++++++++++++++++++++++++++++++++++++++++++++--=
=2D-------
>   1 file changed, 49 insertions(+), 10 deletions(-)
>=20
> diff --git a/fs/btrfs/defrag.c b/fs/btrfs/defrag.c
> index 87aa7b1d36b907..cf59dd23344b33 100644
> --- a/fs/btrfs/defrag.c
> +++ b/fs/btrfs/defrag.c
> @@ -1227,8 +1227,45 @@ static int defrag_one_range(struct btrfs_inode *i=
node, u64 start, u32 len,
>   	return ret;
>   }
>  =20
> +struct defrag_ra {
> +	struct file_ra_state *ra;
> +	bool check_cache;
> +};
> +
> +static void defrag_readahead(struct address_space *mapping, struct defr=
ag_ra *state,
> +			     u64 start, u32 len)
> +{
> +	const pgoff_t index =3D start >> PAGE_SHIFT;
> +	const unsigned long nr_pages =3D ((start + len - 1) >> PAGE_SHIFT) - i=
ndex + 1;
> +
> +	if (state->check_cache) {
> +		unsigned long i;
> +
> +		/*
> +		 * Check one page past the target so we can start readahead
> +		 * before reaching a gap. This is only a hint, as we still
> +		 * check each folio when preparing the range.
> +		 */
> +		for (i =3D 0; i <=3D nr_pages; i++) {
> +			void *entry =3D xa_load(&mapping->i_pages, index + i);

I'm not a fan of direct XArray access into page cache.

We only have one such usage in btrfs, and it's to workaround the=20
PAGECACHE_TAG_*.

I don't think we really want to add such usage.

Furthermore, unlike you previous patches, you didn't provide any micro=20
benchmark.

I'm wondering if this is really any better than plainb=20
page_cache_sync_readahead() call.

IIRC, that page_cache_sync_readahead() shouldn't need to submit any IO=20
when there is already a cache folio.

