Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796503319;
	b=swSZcSztxZ6REOeua0+CJGqU3/0aXb+cWCHj5Iv2WYSustsf9ABx3ncohymXoWXN0xO5
	 C2wf9Phl0DgoCiQ7fI+sDiCCxXTOSrrGBdw9wd5S0MR806tB22+dTNp3xNNEcPHo4w6qR
	 0w2zZoNQw6XtLu/u1CLNLFd1zYqPr+fqUfTZEjEEYfiysmK9eNdRo9Mp0R9iSCK07WQVD
	 Vtm+vn2KIojkGgNhMMUMHCt1T+zZRcoYNBgovhoueZpkdzRMIbRxHtn0L/xBx7Wvi2Yue
	 vTcVPxwcBE2zZ8N4bHYpegOJ0msg2BskpDrOco/DYcOdO+WjuHT3qvRm5rV7A+X624Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796503319;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
	b=RX8FQcL2jssWOsXEV+8W6Xv0YqnWzWo9VzmLqdjg915FfwREICWhGxjnl3Qs90c21Rf4
	 /p9CGC5QKMLY6Tx+8uiPivNr+0NUhOwHhwmsm2ZamyokbGZSZHv7D5ySAYs427JmLRJ5u
	 +VUmjJeV4ptmYdMBbspwhNEY9JkZFzI2TkY8H/cNozyt445JLbuJg7Tv840lruWzURouL
	 oqnMOoAhTi+VeUyH3Yqep2ThuZVgElh55ShQYW9cVfM7VSU39c/dbEMgj7IEMtoomY1Ca
	 uFUzP5qqkYmWOvXncmDxs8Cn6zh+Xr2N2o/XvogpsL0SYnZkxctLnYf7kjjKN3z8MWA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8CCC606A32F
	for <linux-btrfs@vger.kernel.org>; Sat,  5 Dec 2026 20:41:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8CCC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rX396U7I
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b8627e0eb2so2536372a12.2
        for <linux-btrfs@vger.kernel.org>; Sat, 05 Dec 2026 12:41:58 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796503317; cv=none;
        d=google.com; s=arc-20260327;
        b=Uv6qLbA+ucGSxEaBTrMN/0wi9Cn3swbX00n4J5ZH8BfhyDaHSRZuaQ5KGv9S3D6sRF
         nCbizysbhBhaeT5r2JHMNlo9BVG22B+1rwxazRs4XUYMV+MV+HnaNEa3uUh64fRdMH3S
         r/Y+MBh10XqSEcmgwsn9gZuyKiXOLvrXNItPmnz1GjdLYLkdhSAGM77wFlPuyHVPNUDA
         Es10DQO2m+2pv21o4F47BXmlIMDiE4ON626wUj1/X+nsTWMjaUrt6GzRyfZIBEWjdMBd
         Pprd8zHXk/n1JrpXQ8A4HFwC2NaBC0mltCPBCVvZ/BBxmMdF0YcS2wbbVJYmX7rQgGDF
         e6tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        fh=m2X6shhiK3Bhbr2DEJ1TqdOsT0PIKxPRS9GIoKtf4wg=;
        b=LtG6ZW9kPAU44WqHfl0gUUwXDKqeIjzgF7PhCybnlKu+Pv6HBph4JZfs+pxSh0twEX
         p9iA+dB6v03TAPlIBCHK90dKUMy40q+3ml8Y6G3leqlzZFoIz6NDoHC3Kl1MDfRGts08
         SMQOdkPFmvEobQ5nwiDkg7/mkjEg8L3EO/KaNSZs4t/ozBVbYcboQ1niYAuLN4ppvwfK
         RvP2l8RhV4+5ALMv5rIlP8OfUjb9kkfjpMV+ZyfbgA3YLkFntrebwiXB7PyU3cJfxRRp
         se3z3NZ5h+qhy6MhTHSGdWIemieLsvfKpggIMCNIlApaYeYHIoWr4iaYNEXNfc24uBFM
         6Dvg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796503317; x=1797108117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=rX396U7IYN5V2yRUNj9egh/Ln28U3+oqet4pos/qMAd+nSDk3U8zIZYh1InihbkAl/
         ET7DNm9AJS8CM6FS1d+kn0AlT8TyyJnSyvBC0fk1teQWt+/R8mbaTA4G+N29AEQHtvve
         uYXj4UwWuTD2S9/ideZsKw/Pn4H6HNLnIe4LgokziKCqRKknINst1t9Inj9yNiZiMXog
         hRkrk652LGeFwxL7EVVQmmOIr2glM/sGeyud4QbSO4zk4oi3LVcNxydxlqwGXisTUzvt
         mUIVf8oWdGwVw0DeAJ7rSpZhER2kCiuTWI7etXHiseARi/2acC/Drt5jSS4EkCC1+M+6
         XUSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796503317; x=1797108117;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nz0Fc+XlaEc8TUJC9R90dUiRZ6Rv1hfAKvBS9CKBQq0=;
        b=Snd5Tf2JLjnC46XaHEJliAtNR2ChKF44gSVweyQD3xa4uNND9cMGoXrViKeh7KUfpV
         aSfbbONXmKEPXKlbBIRO8SB8Wfkm5c9pROj9FLzeej6fSuAtGSCLnOSYUjsq559uhZhB
         OksTi6JINcsnXJz0jR0F+/0vmJIdXGia2ZJ4eoou+qcPmxPDtQ0l4oLN1xvv+JYWsx4S
         gaTvR3CGH+RD9bkfzjP3jd69oZooAo6bZuRq64fL6xK5MBXzPqN4Znh8Mxay104+Wic3
         uRXmMyPLQ/LNoRIulR3vJRcCVWbvmyh8R+R/WPCnZnQJRtYlRrLRqUo4gzsarOdRiAVs
         QfXA==
X-Forwarded-Encrypted: i=1; AL+hErFM9n4XlTZO9UbE+j8SV4vjectbKUO7SGwAXT/FJ90rubHjWxJ/Hluzmtwg1+Q+9NnVZ4WErCbffNjrJA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEdeqD+35lHoC9nrPk+E+njdM9hPsR0idTLd2yslId2HaKmK1H6
	lV8cZgBpJEKjiKbpQVioB3JMQ5aA1mF1asiPkMo6F95OxpYgzLmJ4d2uq/QcKaqmuI1qOKHXdyR
	q9Noz9FTnSKHrfkti3QvpG5CBCy6DZoE=
X-Gm-Gg: AZFdTZcU4YuQ9mguyviiWksl/tTkP2908JwxxSoNk0CP8yTRSUzsEVN8oLfqx8t7Cmq
	eO7IjrTvuD0NOL9wFfppv1u7R17I+099WAcmgTvAj29U+pB82VSKg9huBFXPXfVO2P5KnJ3CHfo
	1Tec+rVQGJaRq+BCiEMuP+ITDzzcNe7yBvgKjE4VDz9p+9ewBBTHVVIX2p7wbagN4fMlV7agA59
	PP5OaR3JHBBBQKg2HfRWt2xfhTpJf0ctWdFJjvFn9+fmG34pm3iuYAmDXtY7q+VMLnQcppbOzF0
	CZOk543HBTlXcEsoN9w0l75gE1OsILhLA/MwTx4wWXjsMEjEpEWbsqvPn7NhKKFnyqmXNbj0m90
	CHfF6V8IuKJ7006lxD79i0qmgixn37cL3S4+lbbjqMd9abmRX6f1cwra0srmQAg6ByUrBfQ==
X-Received: by 2002:a05:6402:3716:b0:6bb:791:ff67 with SMTP id
 4fb4d7f45d1cf-6bcc0bf5b9cmr2918548a12.5.1796503317007; Sat, 05 Dec 2026
 12:41:57 -0800 (PST)
X-Mailing-List: linux-btrfs@vger.kernel.org
List-Id: <linux-btrfs.vger.kernel.org>
List-Post: <mailto:linux-btrfs@vger.kernel.org>
List-Help: <mailto:linux-btrfs+help@vger.kernel.org>
List-Subscribe: <mailto:linux-btrfs+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-btrfs+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-btrfs+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261205142411.164484-1-koray.fra@gmail.com> <20261205142411.164484-10-koray.fra@gmail.com>
 <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
In-Reply-To: <CAOQ4uxiFsxiLx6ZwFvEhSVN9v9rykc6f=U_thFTJ05Me-Dn8qQ@mail.gmail.com>
From: Amir Goldstein <amir73il@gmail.com>
Date: Sat, 5 Dec 2026 21:41:43 +0100
X-Gm-Features: Aa3M54oC0bp3nW6ovV_11FtQqC45XkPhVG6lASjgDgRWv8WqUnRdcWwObSa04q8
Message-ID: <CAOQ4uxh6acj7fs+Hjb_WqgUokLigjc8cveyE=NtFWgweBuB-wQ@mail.gmail.com>
Subject: Re: [PATCH v5 09/12] fs,ntfs: advertise COMPR/ENCRYPT xflags in file_getattr()
To: koraynilay <koray.fra@gmail.com>
Cc: Namjae Jeon <linkinjeon@kernel.org>, Hyunchul Lee <hyc.lee@gmail.com>, 
	Jonathan Corbet <corbet@lwn.net>, Eric Biggers <ebiggers@kernel.org>, 
	"Theodore Y . Ts'o" <tytso@mit.edu>, Jaegeuk Kim <jaegeuk@kernel.org>, 
	Alexander Viro <viro@zeniv.linux.org.uk>, Christian Brauner <brauner@kernel.org>, 
	Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, 
	Chuck Lever <cel@kernel.org>, Jeff Layton <jlayton@kernel.org>, Jan Kara <jack@suse.cz>, 
	Alexander Aring <alex.aring@gmail.com>, "Darrick J . Wong" <djwong@kernel.org>, 
	Andrey Albershteyn <aalbersh@kernel.org>, Miklos Szeredi <miklos@szeredi.hu>, =?UTF-8?Q?Pali_Roh=C3=A1r?= <pali@kernel.org>, 
	Lauri Gates <lauri.gates@gmail.com>, Christoph Hellwig <hch@infradead.org>, Dave Chinner <dgc@kernel.org>, 
	linux-btrfs@vger.kernel.org, linux-xfs@vger.kernel.org, 
	linux-kernel@vger.kernel.org, linux-fsdevel@vger.kernel.org, 
	ntfs@lists.linux.dev, linux-nfs@vger.kernel.org, linux-api@vger.kernel.org, 
	linux-doc@vger.kernel.org, linux-unionfs@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Dec 5, 2026 at 9:21=E2=80=AFPM Amir Goldstein <amir73il@gmail.com> =
wrote:
>
> On Sat, Dec 5, 2026 at 3:25=E2=80=AFPM koraynilay <koray.fra@gmail.com> w=
rote:
> >
> > Introduce FS_XFLAG_COMPR and FS_XFLAG_ENCRYPT and update
> > fileattr_fill_*() helpers so file_getattr() and FS_IOC_FSGETXATTR
> > advertise them too, in preparation for upgrading ntfs to the masks
> > API ([1] and newer versions).
> >
> > Since FS_COMPR_FL is read-write only with FS_IOC_SETFLAGS for some
> > filesystems, put it in FSX_RDONLY_MASK but not in FSX_COMMON,
> > following the FS_XFLAG_CASEFOLD example.
> >
> > Since FS_ENCRYPT_FL is read-only with both FS_IOC_SETFLAGS and
> > FS_IOC_FSSETXATTR/file_setattr(), put it in both FSX_RDONLY_MASK and
> > FSX_COMMON, following the FS_XFLAG_VERITY example.
> >
> > Since during FS_IOC_FSSETXATTR and file_setattr() (without masks) the
> > VFS strips these new xflags (because they're both in FSX_RDONLY_MASK),
> > ntfs sees this as a change on already compressed or encrypted files and
> > rejects the operation. Fix this by checking for fa->flags_valid.
> >
> > Link: https://lore.kernel.org/20261122000856.536902-1-koray.fra@gmail.c=
om/ [1]
> > Reviewed-by: Amir Goldstein <amir73il@gmail.com>
> > Signed-off-by: koraynilay <koray.fra@gmail.com>
> > ---
> >
> > Amir, I kept your RVB since I just copy pasted your change, but tell me
> > if I should've dropped it.
>
> It's fine

Only the fs,ntfs: change it to fs: please

Thanks,
Amir.
