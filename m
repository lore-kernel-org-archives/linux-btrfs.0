Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.17.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796183761;
	b=kFkhkn0WK2N/DEVPvlv1Xc2ca1aAI65mk+LqIaaa5KwHxmy/169jFX+qviyJSlXEpPja
	 x0WRFmJU+gCCVOHDuwDdtFJge+p4qzSCohRvfYervxlgQD1W+bY+rV6EsN7QNxHa0yWp9
	 EibJPO+tum8oSRW7CsV67KFV/32JICLX/K/gPscZHx0G0WqhwleLYyFeIX+5HATCncolh
	 rDTIYz/I4yawRYsgndBz0RTqTZ/tCzUKiZ1Tzfc4ayU27o3ZEcwYvWMHICtg4qYeCXfn8
	 AgqL0onEpPUFPBLs7Y7yUWFUhWFmvXb8gLSdv3Jg7vjpprdEKe1O7OnEV9NKOttL2wQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796183761;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=UawGODVR260vClNHD4vLZ9N3RMy8Fmd7qaRBLnhs0g4=;
	b=TQMkeUNeGKWewA0tceQHhOEgzB7mAYCgr1C1kgIfQKu/Qp1M7MsBo76aAO1g9ru/oC9+
	 ioAPzaXI93lv0iApao9/JLhhQaU8cO3tpOOZlFhF4PbGQ6GxZwFZOWqJJ2bl/mWFjmH6Y
	 ht9m93z2i+H3Ha5vlSIkUQV5Zqszjmt3ter6/xlLmuHcdnNAIkL5SmwM98nz/CJcajBCA
	 verJ3jEo2f6SoTO1xBh9n+EUYI5SQuY9LRJuSQ6iDl5qKJU2Y+TTaj4NRR1hCrTtbv2S+
	 jEQbhpbQyF0oEKMUnRjz14qvQfjSH1XXpp9jtFWtPXTemLU7PDdODmgvi1fHFwGqCLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=hwmv0s1F;
	arc=none smtp.remote-ip=212.227.17.20
Received: from mout.gmx.net (mout.gmx.net [212.227.17.20])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39078606A322
	for <linux-btrfs@vger.kernel.org>; Wed,  2 Dec 2026 03:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39078606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=hwmv0s1F
DKIM2-Signature:  i=1; m=1; t=1796183758;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:YKIjN7zYuLLLXqcvPIDY2amon5s2
   lRUWsLepCDulAeZn4cO373vTq1UNl9pW/Ur7cl+1rT0uVPZLJYCqalBoNVGG6JUphYGsMEf3tW2
   0fpxHjvoQV8P5bBXYvdFXuqAsWT89ZxUjEn+qHy9yEYGXFcpgCp7XkpBNkBjDdSCKKATENvZSEJ
   ybRnZQRyxzGgormNAYaWwlD72/BNeLluMbYn7lWrrPJ9IgJ7Dt8fIoxC/LGcabNtUazaV/2WGB4
   OFRiXM/tlAIVDhFzbGk8OgVDp6AT5IVjJiob54vmw87jEE/FxnQrGAcYlDopjX89mkegrBOq6Hu
   qx4iGCteZsCqSg==;
Message-Instance:  m=1;
 h=sha256:
   rQQgTFy6+8axYvHHdC2Rml3zQtLPktxTsmic/adTNww=:
   7h7T325GP+0hUyx9hsVvJmWfUzPoNWbnKgJa+Dldkhk=,
  sha512:
   AC9gJZOLdLhOcn5+OwMuTx/o/7D+5Pn1napjHvStvu3+zmZ4H1daoPgUBGjBJ15E4KyMgARjjTFtFeyAQ8bS6A==:
   qElZE4OKsqYZau/geRr4/jF8eoOnlbtQB4q13Rm9zLpDg+L0fL6sHnSwR3SqVBdycN6Cv+nUVGw8mCRUY4tVZQ==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1796183753; x=1796788553; i=quwenruo.btrfs@gmx.com;
	bh=UawGODVR260vClNHD4vLZ9N3RMy8Fmd7qaRBLnhs0g4=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=hwmv0s1FFH+NFisdqAKn7Xl/mWGc+GclbAKMpT/RkW5+cK49kYt7ntmxQly4JFwP
	 Rh1WIMY3KvvPTSV71C/orP50ewcKVDXDWuZ0XEf8ZgbweWLsN5Afb1aUZlkYSsCfE
	 Fv0+9INRPvqDVLYgBnmIChm+osOIDk8mGdXgnEpQafhirciHWKvH+zsf7ok+9BNcT
	 hc26iLhsrTz/Kv/quLhSXMRzVZ5msLAlJ+Q6Mc6gIMtKDjRlWNoJgwqtoWTIP3YzT
	 x15eeC6ZinQuUoh+jTTRvVtUuXQrGN0u6F6z0pQsxvFSl+JtivIXWUyaZ16Ve+Btt
	 KZVSnedH+cRefCsZ5w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx104
 [212.227.17.174]) with ESMTPSA (Nemesis) id 1MgvvJ-1y8TZ60Vo5-00cxIA; Wed, 02
 Dec 2026 04:55:53 +0100
Message-ID: <40076caf-bd1d-4a32-9f4e-04457f4ad2db@gmx.com>
Date: Wed, 2 Dec 2026 14:25:47 +1030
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
To: Brahmajit Das <listout@listout.xyz>
Cc: dsterba@suse.com, linux-btrfs@vger.kernel.org, clm@fb.com,
 mason@kernel.org, linux-kernel@vger.kernel.org,
 syzkaller-bugs@googlegroups.com,
 syzbot+d6f123d4060990f0f3ff@syzkaller.appspotmail.com
References: <6ab2d179.e8212013.2d060.0001.GAE@google.com>
 <20261130182637.468143-1-listout@listout.xyz>
 <38aa11f8-b9c2-4f3e-a7fb-ac385cee42ce@gmx.com>
 <20261201131410.2434793-1-listout@listout.xyz>
 <fdcf86b0-4003-4f9b-a0fb-b02b1d11f441@gmx.com>
 <20261202033438.4123317-1-listout@listout.xyz>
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
In-Reply-To: <20261202033438.4123317-1-listout@listout.xyz>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:5zUlH1pK86t5Kg5sEmfTGZ4kBddGRXfXXlPoujKftsJBvnZYV42
 W3tgazydHad8WrFNLvNZ43vwuV+3c4FYZcdvOivOJBTb7TgOVfAHKYrpML+FIBDPAWlqYma
 6mPXyhVJYHJ+zz6KOKaV8GHQZWoJex07C2vFcqKDpcNuqtyu4NLaLajXtEd1yzmqsX1Uzou
 wy0iCx45zbWLAX8gJ3HNQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:LU6oGRhq74o=;q/KYEeE6E9ah5RXzr8OAIINq//R
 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
 h+3XNc3EWoZ0+Gp0Gw==



=E5=9C=A8 2026/12/2 14:04, Brahmajit Das =E5=86=99=E9=81=93:
> On 2026/12/2 Qu Wenruo wrote:
>>> Agreed, that's better. For v2 I'm thinking of making btrfs_release_fol=
io()
>>> refuse to release while folio_maybe_dma_pinned(),
>>
>> Would that race? E.g. at the time of btrfs_release_folio(), the folio i=
s
>> not yet pinned, but after the check, GUP pinned the folio, resulting th=
e
>> same folio private cleared problem.
>=20
> I don't think a new pin can cause it. btrfs_release_folio() only
> releases a locked, clean folio. A clean folio of a shared mapping has
> all its PTEs write-protected (folio_mkclean() at writeback), so a new
> FOLL_WRITE pin, the only kind that re-dirties the folio when released,
> has to take the write fault -> btrfs_page_mkwrite(), which locks the
> folio and does set_folio_extent_mapped() before the pin completes.
> GUP-fast doesn't bypass this either, since it requires
> pte_access_permitted(pte, FOLL_WRITE).
>=20
> The real gap is that folio_maybe_dma_pinned() only catches FOLL_PIN.
> Legacy get_user_pages() + set_page_dirty_lock() users would still
> re-dirty a folio after its private was released. So I agree the check
> isn't enough on its own.
>=20
>> I'm wondering if we can re-attach the private structure during
>> btrfs_data_dirty_folio() to close the loop?
>=20
> That looks more complete to me: it covers FOLL_GET users and the
> beyond-EOF folio invalidated by extent_writepage(). Some constraints
> I see:
>=20
> - ->dirty_folio() can't fail and may be called in atomic context, so
>    the allocation has to be GFP_NOWAIT. (For the PTE lock caller the
>    folio is already dirty, so private should already be there.)
>=20
> - btrfs_alloc_folio_state() returns zeroed bitmaps, so for an uptodate
>    folio we'd need to fill the uptodate bitmap before marking blocks
>    dirty/fixup.

If the folio has its private removed, can it still be uptodate?
That folio should be invalidated, thus I think it should not be uptodate=
=20
either.

>=20
> - If the allocation fails we still need a fallback. Writeback can
>    sleep, so I'd make extent_writepage() attach private with GFP_NOFS
>    before the beyond-EOF check, so btrfs_invalidate_folio() always sees
>    it there.
>=20
> So for v2 I plan to:
> 1) attach private in btrfs_data_dirty_folio() if missing, including
>     for folios beyond EOF;
> 2) attach private in extent_writepage() before the EOF check as the
>     fallback, instead of skipping folio_invalidate() as v1 did.

If that only affects folio_invalidate() call, I think you can add do the=
=20
attach inside that beyond EOF branch, so it won't affect the existing=20
unexpected dirty folio check.

Sorry I'm not an expert in the GUP part, although it sounds fine to me,=20
some review from others would definitely help.

>=20
> Does that sound reasonable? For the in-EOF case with a failed
> allocation, I'm not sure how best to record the fixup without the
> bitmap. Treating the whole folio as needing fixup would be simplest,
> if you're fine with that.
>=20
> Thanks,
> Brahmajit

