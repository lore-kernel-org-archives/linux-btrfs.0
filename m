Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798427771;
	b=3IReqosD4KiH2YhoKadpGmFQeCmsli9NjekCZ8x1cN11fhmkHxlU8Ldz77n87eTmSYUK
	 1MtHNVWQ496p2qHdwRxhO1+9muYZFdDBflQSEU3mZBeSwxMxJKei/Qa0InXogiu/Kh8nA
	 HLPqLtjnE0Yjnqr4sEjvF5YtSbuIaQHYXkcdDvFFsqA9prRRZ7ImDF6fOycnDEjfQXFWT
	 6E3BDYi/SS06yzh0hm8Qr4B/RAUt6Dh5RZlOTEMbzBOICmRVLJAqHGll373sfBv+JD8qf
	 FCWG5z8oRWmp91eCdovazOHOFKpK3G3MCP+ZxAxDHJqd5miAQ6Cnv/YbIzn3VCTe+dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798427771;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:Autocrypt:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=n0cSgsh89S8x68CgLJbyMhctOLxgfyb5zAnMBX3lChk=;
	b=SrfPnhubZ/ARqmw3vNO9hw9n00xaeHb7r762ibyac5vcjgo3J2AO2wtFKMwFosp5d7Hi
	 QGQIy3qxknnuFygWfkL6rRJVNkCw3ZzFB8aDW2ah1bINt7YCJqn24FJMSPFZUYTDjve5X
	 vvZdtTu1lBXHzP864rY3ycDlOV6dVA8tfX6WHfB5GK82+0R7nUYabhBKDLgb7y4wVAObm
	 /2MAFteifQwRCHlz+w3XtSIkxgavHog/b7YLVdW4EBvp5anFWrDovXQAi0tUmjNUOyzjr
	 Ic59fa6a0Zve39M8oIW8sxT6JIC4+y9zYMlMOmCFeSnyPN88CN4CJD0t2L3YwKaGJOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.com;
	spf=pass smtp.mailfrom=gmx.com;
	dkim=pass header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=ckakYnjo;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E636606A31F
	for <linux-btrfs@vger.kernel.org>; Mon, 28 Dec 2026 03:16:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E636606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.com header.i=quwenruo.btrfs@gmx.com header.a=rsa-sha256 header.s=s31663417 header.b=ckakYnjo
DKIM2-Signature:  i=1; m=1; t=1798427768;
 mf=PHF1d2VucnVvLmJ0cmZzQGdteC5jb20+;
 rt=PGxpbnV4LWJ0cmZzQHZnZXIua2VybmVsLm9yZz4=;
 d=gmx.com;
 s=s31663417:rsa-sha256:rOK9tS7vZbb/LoOR+mrHcOIX24Sg
   0vbwnSyHWuaLOBxmtVpklKHmNLpNtH86QnPLF0VTOfedvgcHcAq+LcbkfKeV8B280lwHMjRd7+q
   LE6TXVP/5qIrZjsvAeh71GvRLq+xmlLBpp5+ikZ1IxpXiQ7y2krKaMLR6ZlNmqZbvByKMSGzmXi
   RNwkM1KofEfyvNMgNjI+E291JNgMLs3r62TvUcS7eOYODSNq+fgJGACr0BBWmBm5qz5IKvCrYtz
   RdlfOJhOu88RxQnjbm8EumCoLI3ET940fcSThu+Kua2DW66Gr8cApoeYrmeIWo+/gC36Ujx67FF
   hhgk0ohN2CmXSQ==;
Message-Instance:  m=1;
 h=sha256:
   VKgWa5TIx+SqIi3tysY77GfVqoGnuPV8C7che5smLME=:
   hIYGmSDODX0Jm/6Dbmk5O8LQhdRmDb0eiu1zBM0gKoM=,
  sha512:
   2491MzA5YzjkdnXfRF97rwHVMPHG2jUKoboNKeROaDdUEme80ggLeqebVbeI443C2Bp54q/5uJEfEMSW/DUlPQ==:
   ig3ldOM731hPCIKVMGMs1zYgBtYEbtcMZuA2vnbVKPZ5kvDrExMFDF4e2ofaVjE4ygN6EnnURGaLokHiDEKKGw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.com;
	s=s31663417; t=1798427749; x=1799032549; i=quwenruo.btrfs@gmx.com;
	bh=n0cSgsh89S8x68CgLJbyMhctOLxgfyb5zAnMBX3lChk=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=ckakYnjoDJzWX14ujdwE2OW4AwKF3ef3U91SPHR/nWvH/OYk92GSmeOJChnGbJkB
	 pCPRYTipoIBMYg5IvEF0PhG3w/6BccyMcL5H+p7ORATX7NsOmVTZHhnRn0jYCfPBJ
	 vAkSD0tqh9+09UuaoO6+834rZoXc2BYZ9hv+Pkcuhkyi1nMhlA9A+q8RRfNvAaWvE
	 idmDxx0dIKhJ6e5VwLEA9GOVEPsxtty0y0SYbfE+MJKMZFVv1jGe563/K/sfmab5b
	 kLzVKJf1ee8VfwuNzCH1aCMPEcZlxhjvKLjT1/nMpPuRLIQ1416wE7G479DaEInsD
	 WWsE9N8MhKtXwvv1lA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.184]) with ESMTPSA (Nemesis) id 1MvsEn-1yZz0d1fbr-00u841; Mon, 28
 Dec 2026 04:15:48 +0100
Message-ID: <562bc294-34ba-4c48-ba66-79db11f77f6b@gmx.com>
Date: Mon, 28 Dec 2026 13:45:43 +1030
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
Subject: Re: [PATCH 2/2] btrfs: don't report failure when trim is interrupted
To: zhiwei.liang@zliang.me, Luca Stefani <luca.stefani.ge1@gmail.com>
Cc: David Sterba <dsterba@suse.com>, Chris Mason <mason@kernel.org>,
 Robbie Ko <robbieko@synology.com>, Filipe Manana <fdmanana@suse.com>,
 linux-btrfs@vger.kernel.org, linux-kernel@vger.kernel.org,
 Qu Wenruo <wqu@suse.com>
References: <20261028-b4-btrfs-fitrim-interruption-v1-0-bf5c53738b3a@gmail.com>
 <20261028-b4-btrfs-fitrim-interruption-v1-2-bf5c53738b3a@gmail.com>
 <b00f8fc5-89f1-4483-8986-947392837a6b@gmx.com>
 <CAO0HQ0VfHczGkTb0OOxXf38Cnu3sOufi24652UR0AJ5a7wzoSw@mail.gmail.com>
 <CAO0HQ0WMy0zAgSTJMVMLexv00YqJQp1K4e3tu47cSb=et4WkUw@mail.gmail.com>
 <OQk6Lyui0gZ7h6OaPDCGHBSsbM0emXnjGz-mXA0WBZtxGxi0LCKHRxSfyGg-rlhi91iGdjpqWOg1g2PpkFADtAWqJ5fKE_E4DnebOXnsg88=@zliang.me>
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
In-Reply-To: <OQk6Lyui0gZ7h6OaPDCGHBSsbM0emXnjGz-mXA0WBZtxGxi0LCKHRxSfyGg-rlhi91iGdjpqWOg1g2PpkFADtAWqJ5fKE_E4DnebOXnsg88=@zliang.me>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:AYEE6aJzPyu8q6i5dMgh9bbwdTvKf3QGpv8QSYUWt5JpEVay5tk
 66Q49MB8iNXHpv0RAclTYq5LWZrPXnKzIg6YSOEiIbRH4Eeq0DCjVMNhH3HmJv5LiKhqQQm
 yB7VpGFccXIH6cny8kinUDGcRj/10fYilf/ffQIZ2zteXKsPQ9KWDEgYCsT95jqvhgrhtUW
 Jw1Y+f4x0DGyEky9U1PTQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:+vS6PAgc4JU=;wosNOXc9jMIlPEQAD5gtEFNOlJN
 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
 1f7G4UiRt+cVBbiEe4nNATcKb6raYUN7pTN1Q==



=E5=9C=A8 2026/12/28 13:30, zhiwei.liang@zliang.me =E5=86=99=E9=81=93:
> Hi team, I still wish we can get a fix of this issue into kernel. Any pl=
an? Thanks!

All my bad, too many pathces to review recently, thus forgot to push the=
=20
series.

Now pushed to for-next.

Thanks,
Qu

>=20
> -------- Original Message --------
> On Thursday, 11/26/26 at 06:18 Luca Stefani <luca.stefani.ge1@gmail.com>=
 wrote:
> Sorry to ping, is this getting tracked somewhere?
> It's not an important fix, but one nonetheless :)
>=20
> On Thu, 29 Oct 2026 at 09:56, Luca Stefani <luca.stefani.ge1@gmail.com> =
wrote:
>>
>> On Wed, 28 Oct 2026 at 22:07, Qu Wenruo <quwenruo.btrfs@gmx.com> wrote:
>>>
>>>
>>>
>>> =E5=9C=A8 2026/10/29 04:25, Luca Stefani via B4 Relay =E5=86=99=E9=81=
=93:
>>>> From: Luca Stefani <luca.stefani.ge1@gmail.com>
>>>>
>>>> Treat cancellation as a successful partial trim as ext4 and XFS do.
>>>>
>>>> Reported-by: Zhiwei Liang <zhiwei.liang@zliang.me>
>>>> Closes: https://lore.kernel.org/20261028-btrfs-fitrim-freezer-v1-1-0a=
d1d58aa94d@zliang.me/
>>>
>>> In fact you should use Link tag here, for the original patch as a
>>> report. Not Closes tag.
>> I think that was my original intention, but I mixed up the patches.
>>>
>>> Otherwise looks good to me.
>>>
>>> I can change the tags at merge time, so you don't need to resend the
>>> series, unless there are other reviews that requires code changes.
>> Thanks! Will fix them up in case.
>>>
>>> Thanks,
>>> Qu
>>>
>>>> Suggested-by: Qu Wenruo <wqu@suse.com>
>>>> Signed-off-by: Luca Stefani <luca.stefani.ge1@gmail.com>
>>>> ---
>>>>    fs/btrfs/extent-tree.c | 5 ++---
>>>>    1 file changed, 2 insertions(+), 3 deletions(-)
>>>>
>>>> diff --git a/fs/btrfs/extent-tree.c b/fs/btrfs/extent-tree.c
>>>> index 242db255cf1c..90e581c29609 100644
>>>> --- a/fs/btrfs/extent-tree.c
>>>> +++ b/fs/btrfs/extent-tree.c
>>>> @@ -6926,7 +6926,7 @@ int btrfs_trim_fs(struct btrfs_fs_info *fs_info=
, struct fstrim_range *range)
>>>>                        bg_failed, ERR_PTR(bg_ret));
>>>>
>>>>        if (ret =3D=3D -ERESTARTSYS || ret =3D=3D -EINTR)
>>>> -             return ret;
>>>> +             goto out;
>>>>
>>>>        ret =3D btrfs_trim_free_extents(fs_info, &group_trimmed, &dev_=
failed, &dev_ret);
>>>>        trimmed +=3D group_trimmed;
>>>> @@ -6935,9 +6935,8 @@ int btrfs_trim_fs(struct btrfs_fs_info *fs_info=
, struct fstrim_range *range)
>>>>                btrfs_warn(fs_info,
>>>>                        "failed to trim %llu device(s), first error %p=
e",
>>>>                        dev_failed, ERR_PTR(dev_ret));
>>>> +out:
>>>>        range->len =3D trimmed;
>>>> -     if (ret =3D=3D -ERESTARTSYS || ret =3D=3D -EINTR)
>>>> -             return ret;
>>>>        if (bg_ret)
>>>>                return bg_ret;
>>>>        return dev_ret;
>>>>
>>>

