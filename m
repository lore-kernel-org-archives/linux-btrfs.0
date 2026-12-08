Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796694822;
	b=WVK1iFSiYhS9mdMf3RtMuDngxeNUkm225wALB81SLhIPgSL05OUmFm2jcCIa+YimGREd
	 kjWjLMHTD4NrWP6gH5j9ft2yW77ijtnB1hHy2ADT3jmy4sPUChexJ0vdfFAOuPrOa+bWh
	 fbZbNIpFc742xQnBSLPfo7fy/mSdhP8xi7EFqgJA+VxSFNBV9IAZCrGxVaIQdP7CJpYvb
	 SwPIibUs9LqgpMHMVPcBbPHkHwa8nIw6Q2IuYw5S39b+Wx40jN1mqPOYi/PyZc+Z+FoCl
	 sSsO9DtxXn/3Fp9OEJ+b79tWMFNKh4nsMLI05WiQHgDVDLG7yDkPuJq9DumHVeTgy6w==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796694822;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=fDJWuYCgreu3iK+AgoS0PuyTlTpzB/0vWInKrFjazCs=;
	b=pVCHFchzJBbkbtKQ4SErkbQIe/nvFwIp33ZMOyWBg5jvjUEn/Pq7ERkChqwW8pSS/5L0
	 hrLpxE9/LEdV2udCf3Wf+W7IN2+9WJ+CXFOaOpSypqLYAZdMRqdNdayBYon27JqOXx1a4
	 IR5Cn9lvowOxKkthyjKVnQv8pA2vRbpHXFJxfRMYbr0ymlfqvV9bMuvCw/23mjTfs8G1J
	 5T4OKfp+jPZLtJs4Z2WDu1ZBrFVEAayG0eyY5+fgYk6cUxqYdEAfAmlpVQFNYdPXzLiT7
	 D8RUJ5p+DSvOhgX/vtaXjaoluUTunqmM+x++J7c1hl47LfANT8ZbR5Qsh9l9J9clxFw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=iiitd.ac.in;
	spf=pass smtp.mailfrom=iiitd.ac.in;
	dkim=pass header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=g8fQ3rSP;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.54
Received: from mail-ed1-f54.google.com (mail-ed1-f54.google.com [209.85.208.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D66606A32D
	for <linux-btrfs@vger.kernel.org>; Tue,  8 Dec 2026 01:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 49D66606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=iiitd.ac.in
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=iiitd.ac.in header.i=@iiitd.ac.in header.a=rsa-sha256 header.s=google header.b=g8fQ3rSP
Received: by mail-ed1-f54.google.com with SMTP id 4fb4d7f45d1cf-6b894a5ce3dso422268a12.2
        for <linux-btrfs@vger.kernel.org>; Mon, 07 Dec 2026 17:53:42 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796694821; cv=none;
        d=google.com; s=arc-20260327;
        b=KtkEc7VIkUfAVbsUXlqdU9VMkk5jmaWVT+FW2qLGSDO/jDcoaGdbrpZe9/Y0Pc/O/k
         7KFNlkZtAvp6ch3BJOV1hHj4nQAhmSzm+mUZFMtpII9LjoxmV6XOMnBon59U7BmVmAIP
         573vl/IETK9Ra0LzCvYqO6AeWw8Rr3cdzo0S1SUrh7BIOl4QVsk3uf5o+tBInUU8++wB
         oZvSpvomugy2bQkARz90Lo3yPbYXvOjmPIZi1nBTMJXjCIQ211WV1DcJ2PxYKdbdn0dB
         bEL5QjgCabzXKMURgtprgcMHgzviMLHkvkYm/69a7S8SVHcSsTcAYadj7Y3E1QtzwK0X
         lRIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=fDJWuYCgreu3iK+AgoS0PuyTlTpzB/0vWInKrFjazCs=;
        fh=M6+Tr1/pPrIcpJzU0qXEPk8N1cjz9cb/+uHQG56rvI4=;
        b=U1OXwmOAnGxmE3yJWE9Kv30X+FrJ7U7+AbRdMqgSVlGpGLMCFP9bcImmetGaVbo/fy
         CN/H9lvfzR5H3Oa1xQwhY4/xoeyOK5B9ws/ab6bnujwSD7lOtQ0Kh6AmGzuBQEG5D9lR
         jUPYYqaYLBHs+rm4kTmNZv9xhlrP4hLgqKXATE8fomH5n6NtF8F8aQXSlWWeuRFkqt2u
         ZGvWzdxHByohAcYLgNCUTqLh5foDVCK5ea+oxTdKL3v1hW84OtivzwPv1hCH7ZoEi/Zm
         2Y9/UO7l3FpArBDitVgJsZ34pCSdmuRrGicOaHWBBOGbOUztq19BPk5l7RFk+fMaScLn
         5JNQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=iiitd.ac.in; s=google; t=1796694821; x=1797299621; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=fDJWuYCgreu3iK+AgoS0PuyTlTpzB/0vWInKrFjazCs=;
        b=g8fQ3rSPhQy8kF91z5BT4oMCAt1posIP0fYgK1gmw9gbHUCFM0DZsfC4g9U+iXjcJD
         EdJyEJ2eUXhJ5lZB8QjJ/Sg2RaWLUSVjsRVhU9J4u1YfLy5SddqZhT7cl+hqfeiJWdW4
         aMuPNNUeSoYH7FJjNovKxpV+0/BR44b8nSQKY=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796694821; x=1797299621;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fDJWuYCgreu3iK+AgoS0PuyTlTpzB/0vWInKrFjazCs=;
        b=UNCM9IzVpl8pzY7+sA4lOk5uWseWvo3xo/LSsJiNKuP1lpJl3ssD9ZL2k2+n9R4k5t
         5J7JNKIRKJouk+hCteMtkFgDhY4MF4mTbq+UrZv0sLO2Ecl9PURbEa0cUwkrH+xO1srL
         ufOc/pITUNI6vNX7jY8sHD2IfKkJ3moZ2CQvLFTBjdr8u+b5ALkhuTr0PsNUupFGKiVW
         8XiES3ieTvnZ4QV2o+Ubs8j0wO0+HX9ScJ0v5iPn179Q9Prbn2knuWOYnS2N4z4ULPI/
         TsFOZ5bplJYNK13lAsCGmxjHgIYOhdR0JWn6cX8PgmNlRhRpkBlcVErgbMFlZx1N/C/D
         uSkw==
X-Forwarded-Encrypted: i=1; AL+hErH3vQSkIJ0dLNAXWuKBoijsgPaZTDQ+wczbxA0CeCwnjENdzcD5PvwoCwXcLP9SOdJBsnhYqBxfySZ1fg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGVgKhOPaVsUbZn5o7FmPPU0Nimrybf2Rf74JapILPKsNYa77dg
	U14NUKAeOeDRncaFjHTKEH8lmyp1vk+qQ0AlKXLznSu6RhH8oT4szVac76Rt6OMGE0PRDveGaGo
	ycr5JgFhtffXSpcE0cR3S+QJU58xOM16fP5YeetBdNA==
X-Gm-Gg: AZFdTZffiXqt6qyHI5rAs2TFnc3SieVNCi6Ac0ygk5EHZmYIcSg4zstxh3kbF4JcNxJ
	bshScLHUhickfwOhAFJoZB9nu7xGkjsxICTLjph+aW58z0W27LlfxBYc2SSZzDEon8bTMoUDzL+
	1Ar/NRDeAMpzQter0zwxrjXRF4LWWwToOXxvEBV3Yygh9mby82Mk7SjCychaUdCCUjYtHKirbDb
	wA/DUGOCC4XTSZXXep7NJFVvLjdaNIRF+TwLMvQA/40lorNR+vBBinSedKsTphZw3VgZIkAUH+/
	FdOIuTl31wIXPTTJzMJBC6OpmnYSJ90KoLhkpxbMBt/imo50syUxsosLAQCwR6/i5556WfB/Uar
	00Zk7Pv7vsNrwru1X2YenQkVWXi+3q4skpN8AYEwXYnmCNTP/yQF2nBWHL7TPE0qaDtFv87v/6x
	tNFX5VCxXCtI8cR9G6qg9XwTKWADDZBkg47mVsMgEgieMiVTEeEOq39VU=
X-Received: by 2002:a05:6402:1f13:b0:6ba:37ab:bbea with SMTP id
 4fb4d7f45d1cf-6bcc1f2a622mr6873154a12.18.1796694820690; Mon, 07 Dec 2026
 17:53:40 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207140632.2586581-1-piyus@iiitd.ac.in> <3b02a58f-7c99-46cd-82b0-4a6fb054b134@suse.com>
In-Reply-To: <3b02a58f-7c99-46cd-82b0-4a6fb054b134@suse.com>
From: Piyus Kedia <piyus@iiitd.ac.in>
Date: Tue, 8 Dec 2026 07:23:30 +0530
X-Gm-Features: Aa3M54oUUr5gIUDOUeUNKMuz1agHRJtionmnjBE_Jupm_E5fgs83t2x8S4pa-ls
Message-ID: <CADq=QSyHAECKk-5g1q2LstYi3+fSMEbNSq0sHc3oXuU=Y16rtQ@mail.gmail.com>
Subject: Re: [PATCH] btrfs: fix out-of-bounds bioc write during dev-replace
To: Qu Wenruo <wqu@suse.com>
Cc: David Sterba <dsterba@suse.com>, linux-btrfs@vger.kernel.org, 
	Chris Mason <mason@kernel.org>, linux-kernel@vger.kernel.org, 
	Kapil Vaswani <kapil@presceralabs.ai>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Qu,

Thanks for pointing us to the tree-checker! Since you've already
submitted a proper fix there, we are withdrawing this patch.

Best,
Piyus

On Tue, Dec 8, 2026 at 2:15=E2=80=AFAM Qu Wenruo <wqu@suse.com> wrote:
>
>
>
> =E5=9C=A8 2026/12/8 00:36, Piyus Kedia =E5=86=99=E9=81=93:
> > Since commit 1faf3885067d ("btrfs: use an efficient way to represent
> > source of duplicated stripes") btrfs_map_block() gives the bioc room fo=
r
> > only 2 extra stripes while a replace is running, and
> > handle_ops_on_dev_replace() adds one for every stripe on the source
> > device.  A valid chunk has at most 2 stripes on one device (DUP), but
> > nothing checks that when the chunk tree is read.  With a crafted image
> > whose RAID5 data chunk has all 3 stripes on devid 1, replacing devid 1
> > writes the third extra stripe past the end of the bioc:
> >
> >    BUG: KASAN: slab-out-of-bounds in btrfs_map_block+0x1017/0x1d50
> >    Write of size 8 at addr ffff888044fedd00 by task x/9446
> >     handle_ops_on_dev_replace (fs/btrfs/volumes.c:6977)
> >     btrfs_map_block (fs/btrfs/volumes.c:7466)
> >     scrub_raid56_cached_parity (fs/btrfs/scrub.c:2100)
> >     scrub_raid56_parity_stripe (fs/btrfs/scrub.c:2260)
> >     btrfs_scrub_dev (fs/btrfs/scrub.c:3170)
> >     btrfs_dev_replace_start (fs/btrfs/dev-replace.c:715)
> >
> > The ASSERT(nr_extra_stripes <=3D 2) comes after the write and is compil=
ed
> > out without CONFIG_BTRFS_ASSERT.  Mounting the image and the ioctl need
> > CAP_SYS_ADMIN.
> >
> > Check the count before adding an extra stripe and fail the mapping with
> > -EUCLEAN; BTRFS_IOC_DEV_REPLACE then fails with EUCLEAN.
>
> Stop doing stupid ad-hoc fixes.
>
> Do it properly in tree-checker.
>
> >
> > This was found with syzkaller driven by an AI agent; the fix and this
> > changelog were drafted with Claude Code and reviewed and tested by us.
> >
> > Fixes: 1faf3885067d ("btrfs: use an efficient way to represent source o=
f duplicated stripes")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Kapil Vaswani <kapil@presceralabs.ai>
> > Signed-off-by: Piyus Kedia <piyus@iiitd.ac.in>
> > ---
> > Tested with KASAN on d70570cf8003 (fs/btrfs identical to mainline
> > c3500c5ef648; the patch also applies to next-20261204): replacing devid=
 1
> > on the image hit this in 3 of 3 runs before, 0 of 6 after, where the
> > ioctl fails with EUCLEAN; a DUP chunk replaces as before.  Reproducer
> > available on request.
> >
> >   fs/btrfs/volumes.c | 31 +++++++++++++++++++++++--------
> >   1 file changed, 23 insertions(+), 8 deletions(-)
> >
> > diff --git a/fs/btrfs/volumes.c b/fs/btrfs/volumes.c
> > index d297acfcf2fa..a8bbc146a5dd 100644
> > --- a/fs/btrfs/volumes.c
> > +++ b/fs/btrfs/volumes.c
> > @@ -6935,10 +6935,10 @@ static bool is_block_group_to_copy(struct btrfs=
_fs_info *fs_info, u64 logical)
> >       return ret;
> >   }
> >
> > -static void handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
> > -                                   struct btrfs_dev_replace *dev_repla=
ce,
> > -                                   u64 logical,
> > -                                   struct btrfs_io_geometry *io_geom)
> > +static int handle_ops_on_dev_replace(struct btrfs_io_context *bioc,
> > +                                  struct btrfs_dev_replace *dev_replac=
e,
> > +                                  u64 logical,
> > +                                  struct btrfs_io_geometry *io_geom)
> >   {
> >       u64 srcdev_devid =3D dev_replace->srcdev->devid;
> >       /*
> > @@ -6955,7 +6955,7 @@ static void handle_ops_on_dev_replace(struct btrf=
s_io_context *bioc,
> >        * the dev-replace process. We can avoid cloning IO here.
> >        */
> >       if (is_block_group_to_copy(dev_replace->srcdev->fs_info, logical)=
)
> > -             return;
> > +             return 0;
> >
> >       /*
> >        * Duplicate the write operations while the dev-replace procedure=
 is
> > @@ -6974,6 +6974,17 @@ static void handle_ops_on_dev_replace(struct btr=
fs_io_context *bioc,
> >               if (old->dev->devid !=3D srcdev_devid)
> >                       continue;
> >
> > +             /*
> > +              * btrfs_map_block() allocated room for 2 extra stripes, =
the most
> > +              * a valid chunk (DUP) can have on one device.
> > +              */
> > +             if (unlikely(nr_extra_stripes =3D=3D 2)) {
> > +                     btrfs_err_rl(dev_replace->srcdev->fs_info,
> > +                                  "too many stripes on replace source =
devid %llu, logical %llu",
> > +                                  srcdev_devid, logical);
> > +                     return -EUCLEAN;
> > +             }
> > +
> >               new->physical =3D old->physical;
> >               new->dev =3D dev_replace->tgtdev;
> >               if (bioc->map_type & BTRFS_BLOCK_GROUP_RAID56_MASK)
> > @@ -6981,8 +6992,6 @@ static void handle_ops_on_dev_replace(struct btrf=
s_io_context *bioc,
> >               nr_extra_stripes++;
> >       }
> >
> > -     /* We can only have at most 2 extra nr_stripes (for DUP). */
> > -     ASSERT(nr_extra_stripes <=3D 2, "nr_extra_stripes=3D%d", nr_extra=
_stripes);
> >       /*
> >        * For GET_READ_MIRRORS, we can only return at most 1 extra strip=
e for
> >        * replace.
> > @@ -7010,6 +7019,7 @@ static void handle_ops_on_dev_replace(struct btrf=
s_io_context *bioc,
> >       io_geom->num_stripes =3D num_stripes + nr_extra_stripes;
> >       io_geom->max_errors =3D max_errors + nr_extra_stripes;
> >       bioc->replace_nr_stripes =3D nr_extra_stripes;
> > +     return 0;
> >   }
> >
> >   static u64 btrfs_max_io_len(struct btrfs_chunk_map *map, u64 offset,
> > @@ -7463,7 +7473,12 @@ int btrfs_map_block(struct btrfs_fs_info *fs_inf=
o, enum btrfs_map_op op,
> >
> >       if (dev_replace_is_ongoing && dev_replace->tgtdev !=3D NULL &&
> >           op !=3D BTRFS_MAP_READ) {
> > -             handle_ops_on_dev_replace(bioc, dev_replace, logical, &io=
_geom);
> > +             ret =3D handle_ops_on_dev_replace(bioc, dev_replace, logi=
cal, &io_geom);
> > +             if (ret) {
> > +                     *bioc_ret =3D NULL;
> > +                     btrfs_put_bioc(bioc);
> > +                     goto out;
> > +             }
> >       }
> >
> >       *bioc_ret =3D bioc;
>
